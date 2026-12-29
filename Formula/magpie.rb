class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7952/magpie-cli-darwin-arm64"
      sha256 "ea77e37a472f5d6bd38023c6b2186157148d1308dc8599a86f8ccea303a35ba6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7952/magpie-cli-darwin-amd64"
      sha256 "26a792cd4b23e8c5d5471654a8d3aa7c305b23eea38af38a5b00a6e9bd89e7f2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7952/magpie-cli-linux-arm64"
      sha256 "3905c61757311c18675d46478de93211fcb79aca9204641214728e2ead2ea11d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7952/magpie-cli-linux-amd64"
      sha256 "89c602c96ea2c5de3e63e7090337546dbeec3667cb0f6e82d2cd4f9cb60369e1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
