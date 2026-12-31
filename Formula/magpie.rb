class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8117/magpie-cli-darwin-arm64"
      sha256 "0d7bcf5c5af38fbc729431fd0c34f661a4269f1fb0c3cc5093051f5fdf8f2257"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8117/magpie-cli-darwin-amd64"
      sha256 "a1f3e99cb36da408869c5c97e40b3005bbd66c95136643a78fcba30bad0f7500"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8117/magpie-cli-linux-arm64"
      sha256 "fe79c60ed02519d236d1ea3bf8f20c2259b2f74fd3694600f064bb6edd5f4584"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8117/magpie-cli-linux-amd64"
      sha256 "306a30c0f15625788e202e5bea91cf4c19559dad768db24ac83455b90a710630"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
