class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6636/magpie-cli-darwin-arm64"
      sha256 "f72ed5f6b9581396bc49c13e38d33994cd9ed33d5b79477f94e4dbd17dd018aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6636/magpie-cli-darwin-amd64"
      sha256 "98f4aef558606e30b291359b6ef3cda18953174f056e3dcf8ff934230c30c7fc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6636/magpie-cli-linux-arm64"
      sha256 "d07434c8ef890550bd820dcc13f214c8d2c2830186c5a6fd2282c25a55bba00b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6636/magpie-cli-linux-amd64"
      sha256 "fac7ebf229c1ac02a7cf74428ad62f16d20b13791375567627309c2fe47b2455"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
