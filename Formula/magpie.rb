class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7889/magpie-cli-darwin-arm64"
      sha256 "dfa60d39dddb81e222cff7c8a3ed50ee7d05924706c8410d53c43708931b3d3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7889/magpie-cli-darwin-amd64"
      sha256 "68f1560340ff2047955aafd4da42bd44a9514dbe9f6d5fa397e8877ab06527a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7889/magpie-cli-linux-arm64"
      sha256 "04e588c400454a68422eadfa4a5f2bf8d28fb1a85afd0a4ec83413ba434e95ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7889/magpie-cli-linux-amd64"
      sha256 "0c65a2178a1637c64fabfb00428e53c858746281d4f836c8f8f8def46cb8785b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
