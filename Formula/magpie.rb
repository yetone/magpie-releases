class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6542/magpie-cli-darwin-arm64"
      sha256 "0daae1e612385022d681d6b7de60d31d653d0f14fef0709775c6e3eae460674a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6542/magpie-cli-darwin-amd64"
      sha256 "ee96d73891dd8905c0d9f451fbb922e9a60fc0a0f0dd94269f75142d61d5b554"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6542/magpie-cli-linux-arm64"
      sha256 "100bd17101a9089a94f1f5edffb3b3a7a20083e258f31d9ceb0b4bb0642cf570"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6542/magpie-cli-linux-amd64"
      sha256 "a1abf44f54b9150dfffcd5af23f647f4cdb60e8b1c1fafeae46eab3ad54cb86f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
