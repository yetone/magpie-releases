class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6067/magpie-cli-darwin-arm64"
      sha256 "2483f52927f75627a9adb6f26eb3275b0dae103ae546580af5c841608eda8340"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6067/magpie-cli-darwin-amd64"
      sha256 "5c3e06f8887d2f7612d72214f5d8dc512198ad77817b8d76594e8e4e2fb8c39a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6067/magpie-cli-linux-arm64"
      sha256 "010983a696f79c691a6331bf0f37d84f466345c69ef12e20f18e578ca16ee7c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6067/magpie-cli-linux-amd64"
      sha256 "51312dd257ecfaa93f21eae18e2ebb8a32c20f7bc7dc76bd838518dc3a8a120e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
