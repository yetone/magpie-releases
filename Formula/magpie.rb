class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5651/magpie-cli-darwin-arm64"
      sha256 "daab636aba63e42a9ef308eec16298511b0f4428e93fbdcb980daf36fee726cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5651/magpie-cli-darwin-amd64"
      sha256 "f5f23e38f366397095758f24bb431dfc342446650295109f8534d746dea5c1d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5651/magpie-cli-linux-arm64"
      sha256 "88f13d48052369d804df9939d98416a0f4fb2550d3ebf9565d51f05ea8b9ea7b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5651/magpie-cli-linux-amd64"
      sha256 "9c58632f6275945687ebb8fda5f3b9d1bc0cb8e0aed8257a31bf707e46b6f02c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
