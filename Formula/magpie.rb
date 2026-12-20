class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6878/magpie-cli-darwin-arm64"
      sha256 "447d74377304a32f4423054d76a639fdcd0947d478af95b62b3db32e5eeb05fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6878/magpie-cli-darwin-amd64"
      sha256 "db289d2629cd93f73ab4cccc49db0dcfe7da1d66fe33e231517e71eb7b3e40c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6878/magpie-cli-linux-arm64"
      sha256 "ef3acc30ba810619774219980851220a299304aa572cecddf3a1bfd958da28b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6878/magpie-cli-linux-amd64"
      sha256 "59a7d82ded57a15caabad66c1991bc6ca5679273673b0013548fd3e81a5f576d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
