class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6185/magpie-cli-darwin-arm64"
      sha256 "f617c2278de6745ca9e30a820addfb652e6691c46564feb149ab1cd6bdb231c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6185/magpie-cli-darwin-amd64"
      sha256 "d0b1d0721f53f8cdf7f3fc9a89700e43e51c9afc7d0798f79a673687f33be84a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6185/magpie-cli-linux-arm64"
      sha256 "acd3339b7b905f5e34dd9f0bf1ba389394eacf338b394c088cdd7faa206a90d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6185/magpie-cli-linux-amd64"
      sha256 "ea2e8341a43092de9f54be7cc30cb2dabfef0eedf71c69d5c2ed81b9e3036cd7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
