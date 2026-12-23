class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7167/magpie-cli-darwin-arm64"
      sha256 "0636b43e931183cb513bc823da7f6251132a515937e94bd2d735024b26e926b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7167/magpie-cli-darwin-amd64"
      sha256 "000c58133b37731fc26bd88cc18a6410ece80ea910aef81f3b40dff88f445a94"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7167/magpie-cli-linux-arm64"
      sha256 "0fa146cede720f0497325f2fc64bc717bb700fd79c5e9bfe0fec7f8ea0b82658"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7167/magpie-cli-linux-amd64"
      sha256 "9c12dec34afda1965785f91e32ac254ef94d2319b44d3e7c62bfeb092f65407a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
