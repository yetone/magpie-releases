class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5394/magpie-cli-darwin-arm64"
      sha256 "68de08c2d1fb1380ba968fac15eda5df3ecc932f73704b14a316e3c30c1f2e70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5394/magpie-cli-darwin-amd64"
      sha256 "83bcfaa30abff0a5a2ebc8779a1e2d43b524e4aa96ed6cbc952b6041684248f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5394/magpie-cli-linux-arm64"
      sha256 "eff551ae77282f1383d16d9802230e99733e06426b88ed8338330576479d18f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5394/magpie-cli-linux-amd64"
      sha256 "e3c57f768c883239cefd734601d11963dae4a7f7b8f8f1bf4a7dbe88e90a89b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
