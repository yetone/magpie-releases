class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7323/magpie-cli-darwin-arm64"
      sha256 "d5b1657b7647507c5ac2e4af5669cd1a001c71b2df90f682f780d8905820018b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7323/magpie-cli-darwin-amd64"
      sha256 "5196980a53e2e8d5f6ebe6e1768188fc65d254458483e583b270fd92834c086f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7323/magpie-cli-linux-arm64"
      sha256 "85469c81950ca9f25578c0e49a17eff38b908005f5bd1bd495d883fc8c1f8636"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7323/magpie-cli-linux-amd64"
      sha256 "6a27dd04c593db5289da575d59d85c2f60a4b83fd845e7737fa3c38239fe3b9a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
