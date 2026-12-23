class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7267/magpie-cli-darwin-arm64"
      sha256 "788020e0efd44c767358264ba40587b38ce5613f666b92e33d9fca85a2030a00"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7267/magpie-cli-darwin-amd64"
      sha256 "45e2e182225ba08bbc57428dd001f47c90fe721eedef8ff978647fa7d966d7f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7267/magpie-cli-linux-arm64"
      sha256 "10c62a8a22f2f95813cbf44437ab1c3e9beb34e16854d4e1b82fac36bfa6c069"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7267/magpie-cli-linux-amd64"
      sha256 "13deb6319a2fbd24ec9773a298ffb211d4375d36c0b617a80030d8b04d5081c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
