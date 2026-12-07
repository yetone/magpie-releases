class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5866/magpie-cli-darwin-arm64"
      sha256 "d51fd8dede4d03919d223291b598e5400d708b3ff5740e4bde5c54a5ea09e4c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5866/magpie-cli-darwin-amd64"
      sha256 "6385709750a3836cbdf675159030e947b0e282ff8d19c2720e7857af542a45a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5866/magpie-cli-linux-arm64"
      sha256 "f7a85d9be8332ca9be24f383a4e81cbd412a1cde6649e5a901f2c823ddd26b82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5866/magpie-cli-linux-amd64"
      sha256 "65a9c828e7fe8c7e25e25d6a12ae5dbf8ec424a627ce924acc92fded98e041ae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
