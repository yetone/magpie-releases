class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7157/magpie-cli-darwin-arm64"
      sha256 "bbf37ee30a11eecbab224f4280603f12d1270a41b4f4c1a80b999d9ccc94ceb8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7157/magpie-cli-darwin-amd64"
      sha256 "4597d5fd7834928f6f1c82163813e48a014113dacce97e5746f7374c6ded4281"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7157/magpie-cli-linux-arm64"
      sha256 "9ab18eed84318e83b1a701b4e01eca5e3add28ff72cc9a2f0b4ebccf658377bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7157/magpie-cli-linux-amd64"
      sha256 "4f4138d3bd4bf89e8b7bcfd53b10ab01e0563e942fff889d59d05ad16e2925c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
