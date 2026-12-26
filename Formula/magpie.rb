class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7794/magpie-cli-darwin-arm64"
      sha256 "c82df9372a5626c2279565cfbc81a3dd425503a567dbd4d4ab1752ee40d4cc5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7794/magpie-cli-darwin-amd64"
      sha256 "9905bdc6023c528988300e02cebaa0a7ea8be9850be5decde3184cd1e24ac0a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7794/magpie-cli-linux-arm64"
      sha256 "670eae3ed320a66d21759603e07100ba1cf404bcde55a6aa4138874c07f9e9a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7794/magpie-cli-linux-amd64"
      sha256 "ddd915892d130d54246fe81c5364ff1a69021ffda66c9f8ab183ec68078cdea9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
