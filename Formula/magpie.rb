class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5623/magpie-cli-darwin-arm64"
      sha256 "31148e2552b2b7f700c3b4189522794efb4fdc2c88244f6d16de3420b638f7e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5623/magpie-cli-darwin-amd64"
      sha256 "aab3bf4bcd5e8cd93f30378cc6eedc19a2f97cb2ab9852e7201607740d9498c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5623/magpie-cli-linux-arm64"
      sha256 "6b17e9eeda7f6d67e29fb181de0eb40a2bb1969ce600df052ea0c5aa066c0821"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5623/magpie-cli-linux-amd64"
      sha256 "a073ef6f88e9baf635f312f33ff6208d4d1d431aa416525b4d4c536245bad460"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
