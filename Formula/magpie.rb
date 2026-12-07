class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5869/magpie-cli-darwin-arm64"
      sha256 "fd60de769a2fe66a50e19bba8bd40ec588fb21cddc329afe793e4afa6dc8ed82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5869/magpie-cli-darwin-amd64"
      sha256 "8eee996154169609005e1626fd6cebbed656aa0fb8df24858e2dc3e668ccf6b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5869/magpie-cli-linux-arm64"
      sha256 "439447278ad5161530ec6c0e0917d5584a1aeb48dd2e615a2ce855bfe8fd5be5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5869/magpie-cli-linux-amd64"
      sha256 "5da4a90989e8aabff04d38aa9df5335a8dac93d16803dda63b76975f449713c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
