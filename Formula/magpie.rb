class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5382/magpie-cli-darwin-arm64"
      sha256 "8cec303076ccda5c49ec0674312183eca5ddf7ca4dabff462ecdc9f85f16f909"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5382/magpie-cli-darwin-amd64"
      sha256 "3ada9b0a620e9d1e22b28e24ecb4c332302cb582ad1f6e53fca30ea84d08d075"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5382/magpie-cli-linux-arm64"
      sha256 "837b77ef1fa3ae57cd5838581da48235d1a30206ab4784aafaff422b9fb46f18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5382/magpie-cli-linux-amd64"
      sha256 "e52f95ceb22c8194f67b08bf3ff390b00889287ec00c40698db168faa729353a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
