class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7205/magpie-cli-darwin-arm64"
      sha256 "c3a8b11cf327e7d013060a0f7ff75a7aa89ce1dfb299a77b31f7643f4227f91f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7205/magpie-cli-darwin-amd64"
      sha256 "ba265961281f084c39c31c9eb7339eded3936f01e8bdc08d984dc916dcf59154"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7205/magpie-cli-linux-arm64"
      sha256 "f6b80a457d52b01a01063cfaa545723b709f9046c39f060c903f316307a209b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7205/magpie-cli-linux-amd64"
      sha256 "3b79ad245678c751c43534db24bd347f3c7c5dc88587e963b6515e8713dab112"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
