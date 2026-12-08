class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5967/magpie-cli-darwin-arm64"
      sha256 "abe4b43fcc891d4d74731f615ae328e4fe6eb9c6aec77de0296e41f6129f0b67"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5967/magpie-cli-darwin-amd64"
      sha256 "f3279416f373e7f12955fb62994d85bce39f970042f6ea22a80adf03fa21ba50"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5967/magpie-cli-linux-arm64"
      sha256 "429e4eb1eb7a0f54fbb3350f88d5e5a0287c0c87b3c0e4ddb0c7941304eb73cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5967/magpie-cli-linux-amd64"
      sha256 "19983eeb4b822b965326e2453f1ada6efd51742b41ffb125c8a9e6dbe46d6507"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
