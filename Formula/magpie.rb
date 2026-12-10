class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6078/magpie-cli-darwin-arm64"
      sha256 "5bce36247896d7117cb4f950668f0d536013b79fa3cf29f7e41d99ba30e66602"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6078/magpie-cli-darwin-amd64"
      sha256 "9c1613197d120f6b60923a05b0be09f7ecdda840f8b52bf8a3028766916bdf6f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6078/magpie-cli-linux-arm64"
      sha256 "98109d28c412fe5acb3ea3cb89e3b83ab5b65df2ea410216121d822c25ab0617"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6078/magpie-cli-linux-amd64"
      sha256 "acc921b7d860c58f67e5de8278d2055b249069bc344ffece42c0e5a37fadf935"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
