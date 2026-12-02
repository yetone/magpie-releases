class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5342/magpie-cli-darwin-arm64"
      sha256 "2d91c2cbd18409fa273793972967ad6b9d8b7bec0576f39d54284af830b115c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5342/magpie-cli-darwin-amd64"
      sha256 "6fd386e4cb6304d51b33e0fc0e2e8d2932fc6498d8c6dc3cedc1f42f361f9a36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5342/magpie-cli-linux-arm64"
      sha256 "c3df8eb542406b789e6cdab3ebbf420410f7334c56742bdb248ec17e687312a4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5342/magpie-cli-linux-amd64"
      sha256 "d1dbc490266065c9a614971125eafcf28dc74c7cb372db9494b3f6db5eaf1e7a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
