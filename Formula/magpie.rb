class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7242/magpie-cli-darwin-arm64"
      sha256 "f86bb794e1cb7d3efc58a6709042db58e1704876373fec1f75700193d67ff591"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7242/magpie-cli-darwin-amd64"
      sha256 "8c7f03741a5bcfce11ed6d35a67612c7f174b568659b622ede06f85eefd9452a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7242/magpie-cli-linux-arm64"
      sha256 "63f22f8b724266933dbde821b92be04baa5ef2f64d1a393ae6ed53381c252bd1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7242/magpie-cli-linux-amd64"
      sha256 "beb098287ae7c9aa8fa13f85d01a6e8db59876fc4dec351fd6388e1aadc4ab62"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
