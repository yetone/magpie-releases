class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5545/magpie-cli-darwin-arm64"
      sha256 "3e0c5d8fe9a96d82db085077e1e1bbb1c8648933dbcef1a1278d95bb44d94491"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5545/magpie-cli-darwin-amd64"
      sha256 "4ad81569c5686eea496b6f1b618aa13e89b7c998656afebba2cd107af28e4a35"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5545/magpie-cli-linux-arm64"
      sha256 "65408be4eef7910064e227cd851e666f9b844378411046a612c578fc0ec665c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5545/magpie-cli-linux-amd64"
      sha256 "0e7d20910eec1f7750bcd3bc905a4abaa0b160e4dca77f2509c312f7604692a6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
