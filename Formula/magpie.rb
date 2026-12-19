class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6777/magpie-cli-darwin-arm64"
      sha256 "f722dc187b022777e8c1a8945ae50b9d4e6d120b12041381ed1e75106b5ed7e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6777/magpie-cli-darwin-amd64"
      sha256 "7fe53a38bba841d9f2f1f613ba474793ce942ba3f5352c380147b46498dfa019"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6777/magpie-cli-linux-arm64"
      sha256 "ef4ac8757bd2cdaed2704225fb48ffeda9401d5bcf1db529610f446d5c004e46"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6777/magpie-cli-linux-amd64"
      sha256 "5a8d3dd73ff7dc6b7e65634db7dac985278bb362216e681361fc5191eb6c9b9b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
