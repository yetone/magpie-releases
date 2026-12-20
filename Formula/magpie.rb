class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6905/magpie-cli-darwin-arm64"
      sha256 "7c6d6cbe0a483851f1c6129eaa159f3e932b9fe9bcc4d8afa72ed5e68761869d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6905/magpie-cli-darwin-amd64"
      sha256 "315ec428bc96d3f389c2521c61f59f2fa5e9dccdd452ca701372621e8dc1f40b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6905/magpie-cli-linux-arm64"
      sha256 "100e26c30f3854104b4ad808acb077ecff809d0665dd18e915f7f3e12144e87b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6905/magpie-cli-linux-amd64"
      sha256 "e64dd094b3d6c9fa93f1d50c46b6cef8fb87ff6a887635ac325117ac87aa0977"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
