class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6055/magpie-cli-darwin-arm64"
      sha256 "d9fe6e5498ff4816bab1f744aff3d67b69fcb070dda9319ec5468670bc0878c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6055/magpie-cli-darwin-amd64"
      sha256 "3fbd5fb7595cdcf440dee1736ca3b4755a2f2a564b98db90f3ac1d1415c74565"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6055/magpie-cli-linux-arm64"
      sha256 "01205e4b8f5636aa85ad70e882157b2f9cb75460d8f633daf280e3c5b77abcf3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6055/magpie-cli-linux-amd64"
      sha256 "64aee91e31a3dc6552a13c33bb7e70f94166ac4536f55bd4386371d881ddb565"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
