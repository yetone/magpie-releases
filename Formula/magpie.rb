class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6621/magpie-cli-darwin-arm64"
      sha256 "7970b0e52cab148b9d48c3ce4d478d41ac04aca0971af340e5b475a9fadb8e05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6621/magpie-cli-darwin-amd64"
      sha256 "dca7f3c94b578ab8ed98bba113deffc7009d978223eff256a7e259252b7d9390"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6621/magpie-cli-linux-arm64"
      sha256 "d8a13a833fc0b32bd9a490e05b0083e9b68e2960c9264cbf835ad66c28d209dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6621/magpie-cli-linux-amd64"
      sha256 "5bf4ddabe578a6ac6fdf813a9752c8d28c38e3a60f5e43bf08cbd3f00d7d22f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
