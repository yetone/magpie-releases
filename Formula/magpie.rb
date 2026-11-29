class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5107/magpie-cli-darwin-arm64"
      sha256 "11e2b4f44b9b53519958fabf5296af0a80139d3918f8089ef6644161c63482f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5107/magpie-cli-darwin-amd64"
      sha256 "25ea0ccfc840f3c008b3abb06cf2050e79693b634f4c4b2b6fe44b532a0f11d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5107/magpie-cli-linux-arm64"
      sha256 "361ec4d0234eadd1e3213e333cabf132d94922297ac706b74864496c932ab2d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5107/magpie-cli-linux-amd64"
      sha256 "dbd53d64a0be95e037cc8a4fd9f4fb575da24a50b8986807a8c2b66c91262f55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
