class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8241/magpie-cli-darwin-arm64"
      sha256 "96765fced9036ccbc6cc305677a5090d17204e098785f1c7eb023b389e9ddd14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8241/magpie-cli-darwin-amd64"
      sha256 "7b173c64eac109de5b15996d437dd47fa6d902f2c1e524ab86290c0e33c33fe4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8241/magpie-cli-linux-arm64"
      sha256 "4c9cb262126c36b45a60282c87a8674260a9805b24abb6ff39df5cc32de41f75"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8241/magpie-cli-linux-amd64"
      sha256 "39a02c729c56d96b009144f6760007a512d1c47561747c2b68e0735ce7804c0a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
