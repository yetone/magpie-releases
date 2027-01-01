class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8179/magpie-cli-darwin-arm64"
      sha256 "2aa73ed21e489ba71f9a041d684974cecb647355cc7ab47af711723a92cbc63b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8179/magpie-cli-darwin-amd64"
      sha256 "fef54198ea2e95fcc3299d6f94c5820e6cf4e9bcb8c5146489ded7ebc8c78685"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8179/magpie-cli-linux-arm64"
      sha256 "5d30e17e445ca68b831a40a9b44b41de9d767acfea25cfa278547aa2374186b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8179/magpie-cli-linux-amd64"
      sha256 "23ebb1741bef1f20931c61d06e412485731213cfdb2bfd84205cb5b175282245"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
