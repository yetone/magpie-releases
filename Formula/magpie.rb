class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6782/magpie-cli-darwin-arm64"
      sha256 "2933bb9c378802b5a4df8df03568c59785c592c0239da8216d11bc3d05ae3fbe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6782/magpie-cli-darwin-amd64"
      sha256 "83f46e7a735bb0973ccdc7ec6912914c317f726ee32acd58ef72d1ab65b1815e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6782/magpie-cli-linux-arm64"
      sha256 "e62f369c77eee9b0497f382400be09c9d12027daf77d388608060d20502de7d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6782/magpie-cli-linux-amd64"
      sha256 "002b302c5f2eb9ee73f86bbf37d1a853260da0c1700f6535594266ea7b21cc84"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
