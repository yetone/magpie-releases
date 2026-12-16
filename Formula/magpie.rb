class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6614/magpie-cli-darwin-arm64"
      sha256 "8824399ecd565863664998fed537b8cd3de5dccd72af7642528ad1367c241cdb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6614/magpie-cli-darwin-amd64"
      sha256 "36e8bf1b18e8b7fcbf20bbaba832e1883a61a798e85806e9a8784b61ca92790d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6614/magpie-cli-linux-arm64"
      sha256 "9e5b96125381166c3da7d8353d29a49f1f0541446aea4e34bdcf368e488d12da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6614/magpie-cli-linux-amd64"
      sha256 "54d41240a0c98a1a88947f0e4255b5605fe3cf93a1496c48eb1d0b7ffa8b7d9d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
