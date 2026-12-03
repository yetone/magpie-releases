class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5523/magpie-cli-darwin-arm64"
      sha256 "d9b4a4dd422ee48916f7e87142fea5f383a072b6a596627f1017246b2af37b87"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5523/magpie-cli-darwin-amd64"
      sha256 "001c49fd7ea840dca758039456e120aab83a4b769fdf650f968f980a29bde374"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5523/magpie-cli-linux-arm64"
      sha256 "6124eaa0b920dc5aaa4bf76e1e7084ad9d309d5f16c6fb147457d2f0138e9a10"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5523/magpie-cli-linux-amd64"
      sha256 "1f74deefbf19c0bc80fce78cb286cc8d789cca36c8994f0b082363db4aac5116"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
