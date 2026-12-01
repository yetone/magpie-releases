class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5320/magpie-cli-darwin-arm64"
      sha256 "0e7dcb222e933976afe2c78dcad7c66e30ae711b014aeaa27614404490d73762"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5320/magpie-cli-darwin-amd64"
      sha256 "c6a593e46e38acbeaba5e99c24ad4dcb649599c94b7d9974800656365f408d36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5320/magpie-cli-linux-arm64"
      sha256 "898aed55d4eef3a9da46d59b46d9c2449f6092f177b723212eeee8fe2ac7f544"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5320/magpie-cli-linux-amd64"
      sha256 "5d9ad7c41345322e937adfcb3b8a269f2be4f2dfbe9d5128657cff688d87da7c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
