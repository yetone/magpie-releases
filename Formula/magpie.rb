class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5803/magpie-cli-darwin-arm64"
      sha256 "44f5fb63c9dfd17fc825b69bdf406b489d988117fdfac9d0d348e79222f427bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5803/magpie-cli-darwin-amd64"
      sha256 "af2d1cc6ade0c174f65b9afe3d8a568bc90ce0c43d628dc2315c1a1efa76e19a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5803/magpie-cli-linux-arm64"
      sha256 "1e6eee2cf2ed39ea968e3071fcd3def8ce85a7c18ce392f291f913330d933a7e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5803/magpie-cli-linux-amd64"
      sha256 "a8e679bbc8aac30bba645f7a3e069b88ddca8d3ecc0a072a4c05b8f2cfa834ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
