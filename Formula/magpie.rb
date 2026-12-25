class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7608/magpie-cli-darwin-arm64"
      sha256 "d16e44253526cdae3bb5db40fdc62086d2b44ad2f4f4b39ff38be05283798d83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7608/magpie-cli-darwin-amd64"
      sha256 "711065bd74b92d2aa0d00bc3b72e61afecee05ea94cd216f3368a92eb14eb88d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7608/magpie-cli-linux-arm64"
      sha256 "4b691ce96429f5ecb73e50a1ada38852396b4e36e82a74e6450133ac99060a45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7608/magpie-cli-linux-amd64"
      sha256 "94b6097204439cd5efeb90f931820f55e6b73b01720f4bfcd711f7c19959d8e4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
