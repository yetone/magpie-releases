class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6064/magpie-cli-darwin-arm64"
      sha256 "abfcbd435ce352c138e9d256b09b3994005b0b5aacadec418b22f23f0881329b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6064/magpie-cli-darwin-amd64"
      sha256 "3fd4326415beac270f861e758037be257a7d3e31cb48c670a3469a439afdc467"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6064/magpie-cli-linux-arm64"
      sha256 "6e1b7834edd386bd30dd02b54069405f59f14a669f40894fae11afd2172b51c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6064/magpie-cli-linux-amd64"
      sha256 "1fb98eef3742f871749150ace3c7bb0298f27607ac9ccd1d7b27df8a111e807f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
