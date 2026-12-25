class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7592/magpie-cli-darwin-arm64"
      sha256 "e45b70535602469bd6f76d3b714eea342fd894489203d414114d49b046f14153"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7592/magpie-cli-darwin-amd64"
      sha256 "4007ff3a85d7d71b031f45b6151a22190bb2fceae1ff582a6b078a524cc17486"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7592/magpie-cli-linux-arm64"
      sha256 "325b826592e7dcb4aaa82441e03ca258f02f3a09d5f9963495170809a0c16008"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7592/magpie-cli-linux-amd64"
      sha256 "51db6951fbd1c929567e398c8cb2e65fb792956e28d755574c20f83b2b7fa3ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
