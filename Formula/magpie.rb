class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7392/magpie-cli-darwin-arm64"
      sha256 "ae1e1a8e00de399eac312872f719f2d076e4bdd61d5c5e1b9dad3acfb31d801f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7392/magpie-cli-darwin-amd64"
      sha256 "03f7541fa3b417a7ec9358184314e4a9ef6b215b0a7c52fcfec477a31b1d7467"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7392/magpie-cli-linux-arm64"
      sha256 "62c265a2c97f1357eba994b013e32d87b47c7458b9019c83b78f86b1243b5b47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7392/magpie-cli-linux-amd64"
      sha256 "5cbd7c6fa7931e781fa468b287ce71ad1f73987008a8de19467c64b5a96197c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
