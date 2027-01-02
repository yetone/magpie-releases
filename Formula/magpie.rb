class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8255/magpie-cli-darwin-arm64"
      sha256 "fc8915b6a2709374954746f4fc701e8e3656b64925a0f649078838b316336e26"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8255/magpie-cli-darwin-amd64"
      sha256 "185e54be12ccf994aaeaee11dd3a8f9c21c6a9af4d3cc29128f929b0bb6f5de3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8255/magpie-cli-linux-arm64"
      sha256 "1a5090b48be5dd5a65bac43fb65abba53e65f4b05ce9257222fc5434f18b481a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8255/magpie-cli-linux-amd64"
      sha256 "503566c75c3e418a041c7020e5e6d0715bec36f7d12ab2c1da05125f12cde97d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
