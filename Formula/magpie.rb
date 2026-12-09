class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6043/magpie-cli-darwin-arm64"
      sha256 "7bb20b0869898672073128e2dc712ae3aebeea54af8c581ea73185e3b393217c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6043/magpie-cli-darwin-amd64"
      sha256 "0b174d591283eb38c5172d5400f35a8bdf4fd04b888b731233436f346639b4e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6043/magpie-cli-linux-arm64"
      sha256 "5152587a113f0e87fc7f69d0f2190ca9cff55517ed3e005b84d3d5b4bfb16ec7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6043/magpie-cli-linux-amd64"
      sha256 "0f3cae318f7022dd8083edb70e5edca1152f0ecb3028072427736376ef42895b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
