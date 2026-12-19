class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6785/magpie-cli-darwin-arm64"
      sha256 "00cc7705d88b63045d6be56923fc627402e64a7924136397828fb355bfab3274"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6785/magpie-cli-darwin-amd64"
      sha256 "428503d1ecd35ee174d92d64485d0bd26e5938b0bfb10e2e3dcce57e7b6c6cc1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6785/magpie-cli-linux-arm64"
      sha256 "3da8766f6985bae3e866df8debc83c7618ba1be0aa7c0d27f1d21b5e030f5cd6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6785/magpie-cli-linux-amd64"
      sha256 "fdd7eb425d0451ea07a48aafa12e34af8ae883c02851354e63a3af09abb4d57f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
