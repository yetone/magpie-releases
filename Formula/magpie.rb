class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7896/magpie-cli-darwin-arm64"
      sha256 "e5901cbf5ae442cbcd1c68b6bcf120fb03be4957b1280500dcc8d54bfb5f55df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7896/magpie-cli-darwin-amd64"
      sha256 "70e95778b63b945e22615e837b8e4b957c014137e5518a5f3068bbf8652733e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7896/magpie-cli-linux-arm64"
      sha256 "df30f5b73a9796d3c1472318a1a02952ebd6e2965457f2bcc4b76bb25d640578"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7896/magpie-cli-linux-amd64"
      sha256 "1c322d5a44dd8dee61c8d07e8e3c6045a080ac090e49b644691f18f18bbc2a98"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
