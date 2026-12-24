#!/usr/bin/env bash
# Checks how release.yml's mac job signs and notarises when Apple's servers
# don't answer. Each step's own text is read out of the workflow and run as
# the runner runs it (/bin/bash -e), with stand-ins for codesign, xcrun,
# security, hdiutil, spctl and sleep: nothing reaches Apple. macOS only (it
# uses its ruby and jq).
#
#   scripts/apple-test.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKFLOW="${WORKFLOW:-$ROOT/.github/workflows/release.yml}"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
mkdir "$T/bin" "$T/steps"

ruby -ryaml -e '
  y = YAML.load_file(ARGV[0])
  want = {"Import macOS certificates" => "import", "Sign magpie.app" => "app", "Build dmg" => "dmg",
          "Notarise and staple" => "notarise", "Remove signing keychain" => "remove"}
  y["jobs"]["mac"]["steps"].each { |s|
    n = want.delete(s["name"]) or next
    File.write("#{ARGV[1]}/#{n}", s["run"].gsub("${{ matrix.arch }}", "arm64"))
  }
  abort "no step: #{want.keys.join(", ")}" unless want.empty?
' "$WORKFLOW" "$T/steps"

# What the stand-ins answer is one word a call, from the front of
# $D/<name>; the last word stays. Each call is recorded in $D/calls.
cat > "$T/bin/next" <<'EOF'
#!/bin/bash
f="$D/$1"
[ -s "$f" ] || { echo ok; exit; }
head -1 "$f"
[ "$(wc -l < "$f")" -le 1 ] || { tail -n +2 "$f" > "$f.n"; mv "$f.n" "$f"; }
EOF
cat > "$T/bin/codesign" <<'EOF'
#!/bin/bash
case " $* " in
  *" --verify "*) exit 0 ;;
  *" -dv "*) echo "Authority=Developer ID Application" >&2; exit 0 ;;
esac
echo "codesign ${*: -1}" >> "$D/calls"
case "$(next codesign)" in
  ok) ;;
  notimestamp) echo "${*: -1}: A timestamp was expected but was not found." >&2; exit 1 ;;
  noidentity) echo "error: The specified item could not be found in the keychain." >&2; exit 1 ;;
esac
EOF
cat > "$T/bin/xcrun" <<'EOF'
#!/bin/bash
if [ "$1" = stapler ]; then echo "The staple and validate action worked!"; exit 0; fi
[ "$1" = notarytool ] || { echo "stand-in xcrun: $*" >&2; exit 64; }
shift
id=2efe2717-52ef-43a5-96dc-0797e4ca1041
line="$1"
case "$1" in
  wait | log) line="$line $2" ;;
esac
prev=
for a in "$@"; do
  case "$prev" in
    --key) grep -q "PRIVATE KEY" "$a" || { echo "no key file" >&2; exit 65; } ;;
    --timeout) line="$line $a" ;;
  esac
  prev=$a
done
echo "$line" >> "$D/calls"
neterr() {
  # v0.1.7371's, word for word
  cat >&2 <<'E'
Error: HTTPError(statusCode: nil, error: Error Domain=NSURLErrorDomain Code=-1001 "The request timed out." UserInfo={_kCFStreamErrorCodeKey=-2102, NSUnderlyingError=0x600002860570 {Error Domain=kCFErrorDomainCFNetwork Code=-1001 "(null)" UserInfo={_kCFStreamErrorCodeKey=-2102, _kCFStreamErrorDomainKey=4}}, _NSURLErrorFailingURLSessionTaskErrorKey=LocalDataTask <E657330A-EC21-42A2-AB1F-593A5D4073FE>.<1>, _NSURLErrorRelatedURLSessionTaskErrorKey=(
    "LocalDataTask <E657330A-EC21-42A2-AB1F-593A5D4073FE>.<1>"
), NSLocalizedDescription=The request timed out., NSErrorFailingURLStringKey=https://appstoreconnect.apple.com/notary/v2/submissions?, NSErrorFailingURLKey=https://appstoreconnect.apple.com/notary/v2/submissions?, _kCFStreamErrorDomainKey=4})
E
  exit 1
}
uploaded='{"path":"magpie.dmg","message":"Successfully uploaded file","id":"'$id'"}'
status() { echo '{"id":"'$id'","message":"Processing complete","status":"'"$1"'"}'; }
case "$1" in
  submit)
    case "$(next submit)" in
      ok) echo "$uploaded" ;;
      neterr) neterr ;;
      idneterr) echo "$uploaded"; neterr ;;
      slow) /bin/sleep 6; echo "$uploaded" ;;
      slowneterr) /bin/sleep 6; neterr ;;
    esac ;;
  wait)
    case "$(next wait)" in
      ok) status Accepted ;;
      neterr) neterr ;;
      empty) ;;
      invalid) status Invalid ;;
      rejected) status Rejected ;;
      progress) echo '{"id":"'$id'","message":"Timeout of 1800.0 second(s) was reached before processing completed.","status":"In Progress"}'; exit 1 ;;
    esac ;;
  log) echo '{"issues":[]}' ;;
esac
EOF
cat > "$T/bin/security" <<'EOF'
#!/bin/bash
echo "security $1" >> "$D/calls"
case "$1" in
  import) [ -s "$2" ] || exit 66; [ "$(next security)" = ok ] || { echo "security: SecKeychainItemImport: MAC verification failed" >&2; exit 1; } ;;
  find-identity) echo '  1) ABC "Developer ID Application: Someone (TEAM)"' ;;
esac
EOF
printf '#!/bin/bash\nexit 0\n' > "$T/bin/hdiutil"
cp "$T/bin/hdiutil" "$T/bin/spctl"
chmod +x "$T/bin/"*
# sleep moves bash's clock on instead of waiting, ten seconds for each one:
# what the stand-ins themselves take on a busy machine is small beside that
cat > "$T/env" <<'EOF'
sleep() { echo "sleep $1" >> "$D/calls"; SECONDS=$((SECONDS + $1 * 10)); }
EOF

n=0
bad=0
opts="-e"
# job NAME: a new job, its runner temp and its folder
job() {
  JOB="$1"
  n=$((n + 1))
  D="$T/$n"
  mkdir -p "$D/tmp" "$D/work/magpie.app"
  : > "$D/calls"
  LIMIT=1800
  APPLE_API_KEY_P8="-----BEGIN PRIVATE KEY-----"
}
answers() { local f="$1"; shift; printf '%s\n' "$@" > "$D/$f"; }
step() {
  local got=0
  : > "$D/github_env"
  sed "s/30 \* 60/$LIMIT/" "$T/steps/$1" > "$D/$1.sh"
  (cd "$D/work" && env -i PATH="$T/bin:/usr/bin:/bin:/usr/sbin:/sbin" HOME="$D" D="$D" RUNNER_TEMP="$D/tmp" \
    BASH_ENV="$T/env" GITHUB_ENV="$D/github_env" IDENTITY="Developer ID Application: Someone (TEAM)" DMG=magpie.dmg \
    CERTIFICATE_P12=cDEy CERTIFICATE_PASSWORD=x APPLE_API_KEY_P8="$APPLE_API_KEY_P8" APPLE_API_KEY_ID=k APPLE_API_ISSUER=i \
    APPLE_ID=a APPLE_APP_SPECIFIC_PASSWORD=p APPLE_TEAM_ID=t /bin/bash $opts "$D/$1.sh") > "$D/out" 2>&1 || got=$?
  [ "$got" = "$2" ] || fail "$1 ended with $got, not $2"
  [ -z "$(ls "$D/tmp" | grep -E 'p8|p12')" ] || fail "$1 left a key file: $(ls "$D/tmp")"
}
fail() { bad=$((bad + 1)); echo "FAIL ($opts) $JOB: $*" >&2; sed 's/^/    /' "$D/calls" >&2; tail -4 "$D/out" | cut -c1-200 | sed 's/^/    > /' >&2; }
# calls LINE...: the calls since the last look. A wait's seconds may be up
# to 150 fewer than given.
calls() {
  local want got
  want=$(printf '%s\n' "$@")
  got=$(awk '
    /^security/ { next }
    /^wait/ { split("400 600 1200 1600 1800", v, " "); for (i = 1; i <= 5; i++) if ($3 + 0 <= v[i] && $3 + 0 > v[i] - 150) $3 = v[i] "s" }
    { print }' "$D/calls")
  [ "$got" = "$want" ] || fail "calls are not: $(echo "$want" | tr '\n' ',')"
  : > "$D/calls"
}
says() { grep -qF -- "$1" "$D/out" || fail "doesn't say: $1"; }
# lost N FILE: the seconds FILE names are N, or up to 30 more
lost() {
  local s
  s=$(sed -nE "s/^(.*answer: )?([0-9]+)(s lost.*)?$/\\2/p" "$2" 2>/dev/null | tail -1) || true
  [ -n "$s" ] && [ "$s" -ge "$1" ] && [ "$s" -le $(($1 + 30)) ] || fail "${s:-no} seconds lost, not $1"
}
quiet() { ! grep -qF -- "$1" "$D/out" || fail "says: $1"; }
ID=2efe2717-52ef-43a5-96dc-0797e4ca1041

for opts in "-e" "-e -o pipefail"; do
  job "Apple answers"
  step import 0
  step app 0; calls "codesign magpie.app"
  step dmg 0; calls "codesign magpie-darwin-arm64.dmg"
  step notarise 0; calls submit "wait $ID 1800s"
  says "The staple and validate action worked!"

  job "one timestamp error"
  step import 0; answers codesign notimestamp ok
  step app 0; calls "codesign magpie.app" "sleep 20" "codesign magpie.app"

  job "the timestamp server is down"
  step import 0; answers codesign notimestamp
  step app 1
  calls "codesign magpie.app" "sleep 20" "codesign magpie.app" "sleep 40" "codesign magpie.app" "sleep 60" \
    "codesign magpie.app" "sleep 120" "codesign magpie.app"
  says "::error::Apple's timestamp server didn't answer: "; lost 240 "$D/out"

  job "the app's tries count for the dmg"
  step import 0; answers codesign notimestamp notimestamp notimestamp notimestamp ok
  step app 0
  : > "$D/calls"; echo 300 > "$D/tmp/sign.lost"; answers codesign notimestamp
  step dmg 1
  d="codesign magpie-darwin-arm64.dmg"
  calls "$d" "sleep 20" "$d" "sleep 40" "$d" "sleep 60" "$d"
  says "::error::Apple's timestamp server didn't answer: "; lost 420 "$D/out"

  job "the app's lost time is kept"
  step import 0; answers codesign notimestamp notimestamp notimestamp ok
  step app 0
  lost 120 "$D/tmp/sign.lost"

  job "another codesign error"
  step import 0; answers codesign noidentity
  step app 1; calls "codesign magpie.app"
  quiet "timestamp server"

  job "the certificate can't be read"
  answers security bad
  step import 1

  job "submit times out once"
  answers submit neterr ok
  step notarise 0; calls submit "sleep 20" submit "wait $ID 1600s"

  job "submit always times out"
  answers submit neterr
  step notarise 1; calls submit "sleep 20" submit "sleep 40" submit
  says "::error::Apple's notary service gave no verdict (tries: 3, submission: none)"

  job "Invalid"
  answers wait invalid
  step notarise 1; calls submit "wait $ID 1800s" "log $ID"
  says "::error::Notarisation Invalid"

  job "Rejected, after a try that timed out"
  answers submit neterr ok; answers wait rejected
  step notarise 1; calls submit "sleep 20" submit "wait $ID 1600s" "log $ID"
  says "::error::Notarisation Rejected"

  job "the wait times out once"
  answers wait neterr ok
  step notarise 0; calls submit "wait $ID 1800s" "sleep 20" "wait $ID 1600s"

  job "submit gives an id, then the network fails"
  answers submit idneterr
  step notarise 0; calls submit "wait $ID 1800s"

  job "the wait never gets an answer"
  answers wait neterr empty neterr
  step notarise 1; calls submit "wait $ID 1800s" "sleep 20" "wait $ID 1600s" "sleep 40" "wait $ID 1200s"
  says "(tries: 3, submission: $ID)"

  job "30 minutes hold for the upload"
  LIMIT=5; answers submit slowneterr
  step notarise 1; calls submit
  says "(tries: 1, submission: none)"

  job "30 minutes hold for the wait"
  LIMIT=5; answers submit slow
  step notarise 1; calls submit
  says "(tries: 1, submission: $ID)"

  job "Apple is still at it when the time is up"
  LIMIT=600; answers wait progress
  step notarise 1; calls submit "wait $ID 600s" "sleep 20" "wait $ID 400s" "sleep 40"
  says "::error::Apple's notary service gave no verdict"

  job "an Apple ID instead of a key"
  APPLE_API_KEY_P8=; answers submit neterr ok
  step notarise 0; calls submit "sleep 20" submit "wait $ID 1600s"
done

# A step at its time limit gets SIGINT, 7.5s later SIGTERM, 2.5s later a
# kill. No trap runs then, so the last step takes the key files.
opts=-e
job "killed at the time limit"
echo key > "$D/tmp/AuthKey.p8"; echo cert > "$D/tmp/certificate.p12"
step remove 0

[ "$bad" = 0 ] || { echo "apple-test: $bad failed" >&2; exit 1; }
echo "apple-test: ok ($n jobs)"
