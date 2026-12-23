class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7211/magpie-cli-darwin-arm64"
      sha256 "d9c0a91777686314d3c8fe7f3653035c7bfe26f79f1d1e0f3c787cfbbe2dee9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7211/magpie-cli-darwin-amd64"
      sha256 "b3e857f888c36f5991638774f78dc4c215b2819bd89514936c4c93daffccc3ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7211/magpie-cli-linux-arm64"
      sha256 "4286463335b9da8bc9bd4bc818181b8bc628c9c63d9fb3b5a6b5d04b6a2cf864"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7211/magpie-cli-linux-amd64"
      sha256 "24bd6628a413c88b0a9bdf5fd2f93d5ef36cfde497a6580a776edb9b2601eb97"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
