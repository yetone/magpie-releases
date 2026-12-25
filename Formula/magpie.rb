class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7604/magpie-cli-darwin-arm64"
      sha256 "a2bd3001b2c7a61abbeb984a07b45ad6d450a377984041404c55d9333a7db057"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7604/magpie-cli-darwin-amd64"
      sha256 "ef3671eaa5eeb49f943f23dc96caceefb0069fb0757c490c33f9bc085c48d640"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7604/magpie-cli-linux-arm64"
      sha256 "ab49d444286f6766078400dcfbebceaa2809f2f71e6b325f5ee48c81840a5bbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7604/magpie-cli-linux-amd64"
      sha256 "3c14e49e8fc7d68aea8e4cb660a4f03a833aac0171379fc977ee5f419c560442"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
