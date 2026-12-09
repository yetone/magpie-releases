class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6019/magpie-cli-darwin-arm64"
      sha256 "06260eedab40287617f8ddccccb1386a22da3b04f5c9ab4eede6e356d941fed3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6019/magpie-cli-darwin-amd64"
      sha256 "7ec8ac58ce6c2123d568fe1ccb472dc44b7402916d22a9a49b6c1d5c8bc53d3d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6019/magpie-cli-linux-arm64"
      sha256 "14a470a4b75a266de84e6bd0b16f3019878be54bfa8a2589daf33ece52877ae6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6019/magpie-cli-linux-amd64"
      sha256 "b8d706dbdef866771cd4abcb048199fe98215f8bd8c78db010ec8f0f1244c82c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
