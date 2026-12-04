class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5636/magpie-cli-darwin-arm64"
      sha256 "b9052feb7ec0967e25b7f655a230d29ead69a85ed8fc49800343dc8b46866525"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5636/magpie-cli-darwin-amd64"
      sha256 "8214f899149f9956f1e42331b8a9c2a9b31d3891018afe62397f0290714ab748"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5636/magpie-cli-linux-arm64"
      sha256 "8cddee5b661c5a7f82338e8b87f8a20da18bf437eb079ce28ac7a96a9806b637"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5636/magpie-cli-linux-amd64"
      sha256 "5581fb5ea4d696399618610b2f491381495ac3e0c055772670ddc29931a9ab40"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
