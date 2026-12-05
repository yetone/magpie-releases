class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5764/magpie-cli-darwin-arm64"
      sha256 "32a27737f42ce21917b33346fac9ba4db7332c6b51a7efe304cd2585df982df1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5764/magpie-cli-darwin-amd64"
      sha256 "2c833f7f047617d4a309d8dbbcbcb1c86df396fbc4a4f5426ef0b5cb351c0cc3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5764/magpie-cli-linux-arm64"
      sha256 "eed4d1e765fbfbebf5e9f6dc0220b6cb1319a8004b587c5c78dc5f008a2b046f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5764/magpie-cli-linux-amd64"
      sha256 "b934a40b7dbfd9ca95fd89fd18c047eeaeed146d46a78f6434ef7ba75aeeef90"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
