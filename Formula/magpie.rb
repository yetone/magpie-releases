class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8095/magpie-cli-darwin-arm64"
      sha256 "979f1e2c02e1804d4f1dc28bcc15bd751496060e7d1e28b313525ab9fbea0dfb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8095/magpie-cli-darwin-amd64"
      sha256 "79080cd181049d88281fdaa93830b5b70ad1777dd8fbb1f3515c3bd195fa2828"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8095/magpie-cli-linux-arm64"
      sha256 "9ee7d07ab9f81becea22acb77d42a87719ba2cce53414b8a0a9952de9b7d5fb3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8095/magpie-cli-linux-amd64"
      sha256 "de00b45b7a01ad9ae654bd60b0770b460503c672b0c03773dc8174c3b9ee03e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
