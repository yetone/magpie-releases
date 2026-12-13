class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6424/magpie-cli-darwin-arm64"
      sha256 "73d194b867a1e6bf55aae31dc0a2c87f7130169931b42c870e2439b4e3950f63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6424/magpie-cli-darwin-amd64"
      sha256 "77b8be26d08aff1388d98487364f705cc3a38987342761a28eef062a835efcd4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6424/magpie-cli-linux-arm64"
      sha256 "57b6eae5b117a42dec299cddb8341cf0275b06abcae2bf3922ff86d9fd4aedd6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6424/magpie-cli-linux-amd64"
      sha256 "84ebed4911e64bc84c3dcb44668b204d30cf382a9b9347faa13f49169be2b23e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
