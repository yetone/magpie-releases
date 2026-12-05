class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5710/magpie-cli-darwin-arm64"
      sha256 "4a73b1f8f3a2220e5aca012f6bcbf68d00a444b47a8e1445119e318f318024e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5710/magpie-cli-darwin-amd64"
      sha256 "6a13b9df8cbe8dc6e8fec3c7da6a18c1913cd29b4fba02ac99161f5aa52d507b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5710/magpie-cli-linux-arm64"
      sha256 "acdf43f859f509696211eb1be1c540cadc5453a34a6acb61a42320ada2752fd3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5710/magpie-cli-linux-amd64"
      sha256 "b0ef643afa82a0945ac110b80ef65fefd69bba66de20dcca8281b707655d5d15"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
