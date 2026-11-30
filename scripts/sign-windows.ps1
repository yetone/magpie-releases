# Signs magpie's Windows exes in $Dir (Authenticode, SHA-256, RFC 3161
# timestamp) and checks that Windows accepts each signature.
#
# The certificate's key lives on a hardware token (a YubiKey or a Certum
# card) plugged into the machine this runs on: since 2023 a code signing
# key can't be kept as a file, so no hosted runner can sign. jsign talks to
# the token itself (PC/SC), with no vendor driver.
#
#   SIGN_JSIGN       path to jsign's jar
#   SIGN_STORETYPE   PIV (YubiKey), CRYPTOCERTUM (Certum card), PKCS12 (tests)
#   SIGN_STOREPASS   the token's PIN (or the PKCS12 password); read by
#                    jsign from the environment, never put on a command line
#   SIGN_KEYSTORE    the PKCS12 file; unused for a token
#   SIGN_ALIAS       which certificate: SIGNATURE (PIV slot 9c), a Certum
#                    certificate's common name; empty when there is one
#   SIGN_CERTFILE    a PEM of the intermediates, when the token holds only
#                    the leaf
#   SIGN_SUBJECT     text the signer's subject must contain (the name the
#                    certificate was issued to), so a wrong token is caught
#   SIGN_TSA         timestamp servers, comma separated
#   SIGN_HOLD        the hold file (below); a default in the runner
#                    account's own folder when empty
#
# A token locks after a few wrong PINs (a YubiKey's PIV PIN after 3), and
# releases come many an hour, so one wrong secret would lock it within the
# hour. When the token can't be opened at all (jsign fails before it signs
# a file: a wrong PIN, no token, a wrong alias), the script writes the hold
# file and from then on refuses to touch the token until someone who fixed
# the cause deletes it. A failure after the first file (a timestamp server
# down) holds nothing.
param([Parameter(Mandatory)][string]$Dir)

$ErrorActionPreference = 'Stop'

$hold = if ($env:SIGN_HOLD) { $env:SIGN_HOLD } else { Join-Path $env:LOCALAPPDATA 'magpie-sign\hold' }
if (Test-Path -LiteralPath $hold) {
  throw "signing is held since the token couldn't be opened: $(Get-Content -Raw -LiteralPath $hold). Fix the PIN, token or alias, then delete $hold on $env:COMPUTERNAME"
}

# magpie-windows-<arch>.exe (the app) and magpie-cli-windows-<arch>.exe
$files = @(Get-ChildItem -Path $Dir -File | Where-Object { $_.Name -match '^magpie-(cli-)?windows-[a-z0-9]+\.exe$' })
if ($files.Count -ne 4) {
  throw "expected 4 Windows exes in $Dir, found $($files.Count): $($files.Name -join ', ')"
}
if (-not $env:SIGN_STOREPASS) { throw 'SIGN_STOREPASS is empty' }
if (-not $env:SIGN_SUBJECT) { throw 'SIGN_SUBJECT is empty: say whose certificate this must be' }

$tsa = if ($env:SIGN_TSA) { $env:SIGN_TSA } else { 'http://ts.ssl.com,http://timestamp.digicert.com,http://time.certum.pl' }
$a = @('-jar', $env:SIGN_JSIGN,
  '--storetype', $env:SIGN_STORETYPE,
  '--storepass', 'env:SIGN_STOREPASS',
  '--alg', 'SHA-256',
  '--tsaurl', $tsa, '--tsmode', 'RFC3161', '--tsretries', '5', '--tsretrywait', '10',
  '--name', 'magpie', '--url', 'https://usemagpie.ai',
  # a file is signed once; signing again replaces, never nests, a signature
  '--replace')
if ($env:SIGN_KEYSTORE) { $a += @('--keystore', $env:SIGN_KEYSTORE) }
if ($env:SIGN_ALIAS) { $a += @('--alias', $env:SIGN_ALIAS) }
if ($env:SIGN_CERTFILE) { $a += @('--certfile', $env:SIGN_CERTFILE) }
# one run for all four: the PIN is given to the token once. Its output is
# kept to tell a token that wouldn't open from a later failure; jsign
# prints "Adding Authenticode signature" before signing each file.
$ErrorActionPreference = 'Continue'
& java @a @($files.FullName) 2>&1 | ForEach-Object { "$_" } | Tee-Object -Variable out | Out-Host
$code = $LASTEXITCODE
$ErrorActionPreference = 'Stop'
if ($code -ne 0) {
  if (-not ($out -match 'Adding Authenticode signature')) {
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $hold) | Out-Null
    $why = ($out | Where-Object { $_ -match '\S' } | Select-Object -First 3) -join ' / '
    Set-Content -LiteralPath $hold -Value "$(Get-Date -Format o): jsign exited with $code before signing anything: $why"
    throw "jsign couldn't open the token (exit $code); signing is held until $hold is deleted"
  }
  throw "jsign exited with $code"
}

foreach ($f in $files) {
  $s = Get-AuthenticodeSignature -FilePath $f.FullName
  $who = if ($s.SignerCertificate) { $s.SignerCertificate.Subject } else { '(none)' }
  if ($s.Status -ne 'Valid') { throw "$($f.Name): signature is $($s.Status) ($($s.StatusMessage)), signer $who" }
  if ($who -notlike "*$($env:SIGN_SUBJECT)*") { throw "$($f.Name): signed by $who, not $($env:SIGN_SUBJECT)" }
  if (-not $s.TimeStamperCertificate) { throw "$($f.Name): no timestamp, so the signature would end with the certificate" }
  Write-Output "$($f.Name): signed by $who, timestamped by $($s.TimeStamperCertificate.Subject)"
}
