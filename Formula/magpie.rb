class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5580/magpie-cli-darwin-arm64"
      sha256 "d405ac1797bf6fb5124a5dcae30cbcd447a058553371100fc0238170bf50152f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5580/magpie-cli-darwin-amd64"
      sha256 "3b1ac31aec739745d0090f5ab82d42c7f7f9ba987b6214217f50ef842adb23aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5580/magpie-cli-linux-arm64"
      sha256 "6a7126229f6d9e32ec45b09658386846bc0085ee4ec1c112289ae34561d72122"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5580/magpie-cli-linux-amd64"
      sha256 "3063ab7e02e5bb44c022487e121b2d55707089dc7109a667c6d398091f85da2c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
