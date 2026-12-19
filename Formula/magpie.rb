class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6822/magpie-cli-darwin-arm64"
      sha256 "c4f30f2133180d36c17ae7e5d980b0bc1eb7febb51d96120916efd81853abe18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6822/magpie-cli-darwin-amd64"
      sha256 "b9d7ac50e576cd190f5875d6842ec34a00e38eb525010ddf3e5093dbcab3379d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6822/magpie-cli-linux-arm64"
      sha256 "d51313756dfa8f2ad186bc1ee4aaadba5540d2cb840a949ad5a588e90dfc55ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6822/magpie-cli-linux-amd64"
      sha256 "1b11d78616312c35208892c45d6f5bc22038cc2643832bb1675cb097e107a110"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
