class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5170/magpie-cli-darwin-arm64"
      sha256 "c369148c60f1d7fe86b5abc12b70a8472ecb9a3b3c48c08a95112aa0c8c60fb0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5170/magpie-cli-darwin-amd64"
      sha256 "1682539b7fdb3e70ac5d64e0067d73b7aae067131cbdfad0255d66d58d91fb8c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5170/magpie-cli-linux-arm64"
      sha256 "d3f3bf6c9fd4406e14a0cdaee4565a4243a67372d19456141782b2ecd59f2b25"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5170/magpie-cli-linux-amd64"
      sha256 "347943d46342fc3357522ce4cc6219262569f8adfc5b1d8ec4a52c8b5cac4f21"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
