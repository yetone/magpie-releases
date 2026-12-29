class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8038/magpie-cli-darwin-arm64"
      sha256 "9e6140a27cbcc40076f1475913ca6fee5da8e8b5bc8fa817d55dc3d6d27c0046"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8038/magpie-cli-darwin-amd64"
      sha256 "502d19b3f0c1ceecea095330921839c5eaffadcc7b22631125667ad61d873750"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8038/magpie-cli-linux-arm64"
      sha256 "574739ec2c390cddf3035cf3e668190a81167e993f9183eda9b9d728a8269bab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8038/magpie-cli-linux-amd64"
      sha256 "31b49435eb8535162b8749005159a43a882affbb1f24b68bf6926a4ad441d1e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
