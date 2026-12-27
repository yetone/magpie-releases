class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7836/magpie-cli-darwin-arm64"
      sha256 "6bb8227927c71c41ebcf575a2e157a6772fdff7e69f0e7d893ddec6c4df1abdb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7836/magpie-cli-darwin-amd64"
      sha256 "c4cfbeb34d588e357b6e4cc58c085e081f8781e8d1c2a1007560adb19b98ed73"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7836/magpie-cli-linux-arm64"
      sha256 "e85c868c749b0d90ff24fd9d0af39f9b764143d8ba2ad32dd18a16fc842d0dd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7836/magpie-cli-linux-amd64"
      sha256 "c3ae93893381bd02a10635529ff2701f07d08134576d538b19772e3590483dbb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
