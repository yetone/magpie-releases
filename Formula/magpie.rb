class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7652/magpie-cli-darwin-arm64"
      sha256 "bc074edc3554e14cfc866d9ff898c330572b73370060fa6d9dee274fdb3c0ee9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7652/magpie-cli-darwin-amd64"
      sha256 "d69dd35000189fc52e441a0ea33a0ade5ff796c2ca970d62cc6495bfea5d8d5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7652/magpie-cli-linux-arm64"
      sha256 "7d120a5757ee46b0c86773513c98d001a5eb02de07d1dd42f5888eb3151aeac0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7652/magpie-cli-linux-amd64"
      sha256 "eb562a8db43846d1cc187e0353b9a0dc299cffde93ebcb4fe7db299bf27c1a1a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
