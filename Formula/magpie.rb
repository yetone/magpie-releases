class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5783/magpie-cli-darwin-arm64"
      sha256 "24676b51cf1cf4a30d431b991242c92c663ae0d991e01a37c4f247be1c930867"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5783/magpie-cli-darwin-amd64"
      sha256 "0777ddd4aaaeb756634618feaa4dec4d32cd1baf12c878c956721c521fc6350d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5783/magpie-cli-linux-arm64"
      sha256 "6bd23137047035c65074236cbfe8318c6f6fbedbebeb66a8158888a6e87e489c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5783/magpie-cli-linux-amd64"
      sha256 "76a6bbbc48b5f775cca1dfb309f19ac824e127f63893464a7a80c1cb23b80813"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
