class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7494/magpie-cli-darwin-arm64"
      sha256 "e3dbba633c674376366124b54c56cbb18a629c0de888ff396ede316b05067f45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7494/magpie-cli-darwin-amd64"
      sha256 "df8057977c24ba98e1d0b0221e0cd37174b3784e6fc61216ab186f722f09aba2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7494/magpie-cli-linux-arm64"
      sha256 "4fbb17c7dee17edf4eb0a6ba62aa0ff6ef78d7e26a2734b20ed6ff38c04833a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7494/magpie-cli-linux-amd64"
      sha256 "613d6b6bb00c13bc2077801b95acdc6231e99d66c1e341083ffdee268fd15def"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
