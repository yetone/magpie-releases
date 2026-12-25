class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7643/magpie-cli-darwin-arm64"
      sha256 "2ed8f74ffc1500c81bb60398daecbc27593b21b183504ae48c321d0b09da5c5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7643/magpie-cli-darwin-amd64"
      sha256 "763b628db1b38c92d3e256916cc27d4b58eadf260c67ff47c87ddc2bcf54ef9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7643/magpie-cli-linux-arm64"
      sha256 "9b65419e7308f847c9c56d2553c8c7c009e988952651064924fb3a79656005c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7643/magpie-cli-linux-amd64"
      sha256 "7d6b6dbed5ce130eefc327262384d7defde88969a43b595d6aceb4d795eb175c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
