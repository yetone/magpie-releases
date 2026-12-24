class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7467/magpie-cli-darwin-arm64"
      sha256 "82422fb65c99c42962f745519d755ea9f876091b5b1fa4493610400138574077"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7467/magpie-cli-darwin-amd64"
      sha256 "3a21b256b8c3aec79ab06406d33079e8d36255fd34135a635a0c9251bc35c46a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7467/magpie-cli-linux-arm64"
      sha256 "1cc83612c78d2db0f0375f3652de4a77f97bf00057e297ca3b498837376773cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7467/magpie-cli-linux-amd64"
      sha256 "a77ebcccbf03b9f179853c0158d3357a19d084d4707b744ff745f417dbc6007c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
