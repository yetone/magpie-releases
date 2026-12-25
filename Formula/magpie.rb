class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7684/magpie-cli-darwin-arm64"
      sha256 "7abbe71239f174d39e5b35c6cd6f98cea8b2c82639c508125e6e33e4a942d5e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7684/magpie-cli-darwin-amd64"
      sha256 "18cf8fa0b336531a54c7a784da5ec77505d5e90ce69e3d5fd746215256c7e3e7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7684/magpie-cli-linux-arm64"
      sha256 "264973fd1f93f8989f7d184f1bab23891990b999805775f85513d37ca7826817"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7684/magpie-cli-linux-amd64"
      sha256 "1f1ea7cb6ba12a85ab3a193d3f69634686871ed5230c9eb9817d69c7fc49b638"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
