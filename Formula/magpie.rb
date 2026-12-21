class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7006/magpie-cli-darwin-arm64"
      sha256 "b11db4e502d8a7e000c55888122dfe0e692f6782c5001941f92270128cf9a8de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7006/magpie-cli-darwin-amd64"
      sha256 "c7ff39eb9fc30f97c6e3ae5cbc2eafa273b35d4941921c673459c0353326e192"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7006/magpie-cli-linux-arm64"
      sha256 "d26fcab09300c67e973540c0f6226424c3df192d6ec1e2204f76442ab5a22ad0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7006/magpie-cli-linux-amd64"
      sha256 "862bf8dce9e4b19b9cf9d4febd6100dc301be5feadebf080b8a82590094d82f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
