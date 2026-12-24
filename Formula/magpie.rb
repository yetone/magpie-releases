class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7452/magpie-cli-darwin-arm64"
      sha256 "27656f5746ca978f9904e70871ead6e244acd1117a13fa497dc0a7e651e89a0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7452/magpie-cli-darwin-amd64"
      sha256 "0a415729c8adf39114710c8402eae7805a6b24bcfa6338fc6538cd30b5e7888a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7452/magpie-cli-linux-arm64"
      sha256 "f65a1ee1b8631fc39ff71bf5fa98864161d06032f130a3c5710f03871ade48ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7452/magpie-cli-linux-amd64"
      sha256 "6fa551dcd083afbfd7ba43feb843f98f97b99fa93ffa6bc9f016e77359a21b4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
