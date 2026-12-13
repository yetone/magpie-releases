class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6366/magpie-cli-darwin-arm64"
      sha256 "0468702dd17eccc5715780e728c1e71cab723bcf9ab92f77d3b07b2fc5356943"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6366/magpie-cli-darwin-amd64"
      sha256 "6c05ef94a19a118d885f79eea305edf8420ac43ab99312fdb573865872af1e1b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6366/magpie-cli-linux-arm64"
      sha256 "0c33d29fb7cb73c27d3ab4c334872733ce278db8696c9c4d2b01a71013afa611"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6366/magpie-cli-linux-amd64"
      sha256 "1ac15e1169d3a537c050685c8c942522581da705ddb9d78abb13865936608cc8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
