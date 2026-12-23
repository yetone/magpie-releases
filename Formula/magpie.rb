class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7178/magpie-cli-darwin-arm64"
      sha256 "5a42a8f1aa711e08d37ce1e5e61dc080be9bd0098d5b31d4496190b3373f2ed3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7178/magpie-cli-darwin-amd64"
      sha256 "e610a60586e12610bc864fd173e4f746faede55110ac2c291a8a7ebcc8335b6b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7178/magpie-cli-linux-arm64"
      sha256 "c460b287424b611248dd70696af1a35dd52559721d00643bfc67007154124b05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7178/magpie-cli-linux-amd64"
      sha256 "a7a21cbf398548ce425b32f62591f8d1aff75420351ae214a25e06f7626c30ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
