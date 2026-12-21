class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7041/magpie-cli-darwin-arm64"
      sha256 "15ab5e836ad4a0c9649d8fd82ba8029fa6385992c5f1a48ab04cdef2c14bcde2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7041/magpie-cli-darwin-amd64"
      sha256 "62b1ed548dc6873a7debf7e7a5dbd899af28b08fd4f6a99d71a23de5da807bbf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7041/magpie-cli-linux-arm64"
      sha256 "9c1a91eee68517f7b61c00487e05dea0644c56fc448c2aeaf2a73e0b837afe69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7041/magpie-cli-linux-amd64"
      sha256 "dc6aab3908e64af941e425bd63368781c5c8c57a9ad3e48743a7f7a6271a760e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
