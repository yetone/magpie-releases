class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5296/magpie-cli-darwin-arm64"
      sha256 "9ce9f7f336634640b6635827125cecf1f6d29614b441e1973809bf51b7b246ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5296/magpie-cli-darwin-amd64"
      sha256 "c9562fdf62ef4b8e28fba032f81caa8a5f70f4be9095dffa6569dc0323760e2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5296/magpie-cli-linux-arm64"
      sha256 "b3c2b5773dbc97450a6db0a1a47ccbb2209e2de09fa2e46a0b1c6788485877dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5296/magpie-cli-linux-amd64"
      sha256 "570711c364ad40a944288d24122c17191b9fce51a666ea0e75cd92eaafe3ca08"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
