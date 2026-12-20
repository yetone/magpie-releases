class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6920/magpie-cli-darwin-arm64"
      sha256 "ee83f5b1b7081dd692d4d1e3fd3ee94df4224172233dc747d516e50c37f26965"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6920/magpie-cli-darwin-amd64"
      sha256 "3e28b855504b15fe341754348abd4d739547833505505ec2c59354c154051b05"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6920/magpie-cli-linux-arm64"
      sha256 "8fd24123484db85a0e2d91fd0a4aaf17ae8426b1c43c8747c890bb0f380e53f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6920/magpie-cli-linux-amd64"
      sha256 "980f254d90fd627110ef9e00cd2cf09c6cf4fea0d94134ebf9a98b23b8e3e5cb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
