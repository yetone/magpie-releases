class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6631/magpie-cli-darwin-arm64"
      sha256 "4ba797306b5ff2cd94aa86a096491a88db2bbec913b91fb3a38a4133b63531d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6631/magpie-cli-darwin-amd64"
      sha256 "d6a133c3e907449c66b5de9726be7c2b69fb2a88f40c87242668561a1cac97d0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6631/magpie-cli-linux-arm64"
      sha256 "d7665d35167dc0eb5269d9c05fda07912b8659c155486a21cca184ff5b14805e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6631/magpie-cli-linux-amd64"
      sha256 "79f5fde43fc3ed001378d800df6e4f2e0af68204374c4423b40a0dd68c71ab98"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
