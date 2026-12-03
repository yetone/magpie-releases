class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5519/magpie-cli-darwin-arm64"
      sha256 "0ece08548e8c476ff8b818f186e92c0f1da4757c2a0a21381ee325b17ddea5b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5519/magpie-cli-darwin-amd64"
      sha256 "6d1d74c39cf8fd70c627664fa43f30fad56de6ce6da6e4e2dd1f9146b9a367e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5519/magpie-cli-linux-arm64"
      sha256 "caf4a777add37eb40742ae89572fdb490599b5bbe1569e4c3e3d31ef0df28446"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5519/magpie-cli-linux-amd64"
      sha256 "aaabef4f59756c9aa357258a1c1540f2653857f77051a489cb8eeabacf5a5ad5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
