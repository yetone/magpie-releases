class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7529/magpie-cli-darwin-arm64"
      sha256 "fab144c994c9d7032a22eb9a961f0867ac85c6592e79ecd40bcc806399d615b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7529/magpie-cli-darwin-amd64"
      sha256 "8c06f9d878acfd2817a90c609d0a237245d1436e74b4a56ff702d64fa23ddd81"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7529/magpie-cli-linux-arm64"
      sha256 "5cd45c84513eab3914d54ee000f0954b0890c37c12a78794cd1dd0fd37359f6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7529/magpie-cli-linux-amd64"
      sha256 "7ae243001a58965ba04bdb992bfee9ddf3f448f7f65eaa56666ad839df9c7446"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
