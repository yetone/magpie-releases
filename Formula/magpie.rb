class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5140/magpie-cli-darwin-arm64"
      sha256 "1d0e3809eb6049dce738d3e660f3264e833f47ebb8e7fee13f3178da25817181"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5140/magpie-cli-darwin-amd64"
      sha256 "4d22bfba43de96b08e843635edd410f4f65cebec037a9bb225aeca3ca16280ae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5140/magpie-cli-linux-arm64"
      sha256 "3fb4d47a9a710da5f0ad5f2609d70700d5e991e82c02430a5d8417ab4e4721d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5140/magpie-cli-linux-amd64"
      sha256 "bf958eb4759e8720c2ffb42f4088d2217e37f71fe74814b970641f0aac2b38c8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
