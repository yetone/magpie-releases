class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6818/magpie-cli-darwin-arm64"
      sha256 "e32a07120cdebbf34b9e9d4ac7cf9ebb7e5a8c7934804b9da47b3ac09ab75925"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6818/magpie-cli-darwin-amd64"
      sha256 "264eceac5d0b34adf59a682f5d1c1f15fd7c753685df268899d1290b5ea14951"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6818/magpie-cli-linux-arm64"
      sha256 "1364d9cd365ebde0bcf5587776b5870574abcaf18415745c1779c3488d79f9ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6818/magpie-cli-linux-amd64"
      sha256 "7eb9d6349756f565ea3546b4ceeedb2827790ca38d425532b17cd4d32430159e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
