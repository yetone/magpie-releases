class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6682/magpie-cli-darwin-arm64"
      sha256 "cb2c8ad29aabd8cf7d2747e1cb68df0d34972060bfbe50bde00ffde4fe53a6cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6682/magpie-cli-darwin-amd64"
      sha256 "237407f27b8c86c58f9de8c50775048c1130a15bb7064ae0dbf3f0669b2538ec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6682/magpie-cli-linux-arm64"
      sha256 "abbf2d7ae2b28d1fc5f390d8d84734fd043e8b58266e635244f461185d74c497"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6682/magpie-cli-linux-amd64"
      sha256 "a1f3cc008743f640fc9b55c590320cbd571a9ef5ff5d8fde50ab241234876cce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
