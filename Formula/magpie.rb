class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7866/magpie-cli-darwin-arm64"
      sha256 "7d305894fcc8de5e6d4704cf6ae5ad44d86a4f90fccba39c44bf0c184bb31c51"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7866/magpie-cli-darwin-amd64"
      sha256 "951ec13277846a689c66b99ea9cba583ac7aad9dbb2e41561bb4c830e66cb335"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7866/magpie-cli-linux-arm64"
      sha256 "c70c774e500df923ee4341fd3f9d6913cc1a3f9a2780ed6fe286a988c3eb1ded"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7866/magpie-cli-linux-amd64"
      sha256 "49867ac7c7a70c5c71db2c9bae439cf58f12dff7b1ce92649655dace644f3f96"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
