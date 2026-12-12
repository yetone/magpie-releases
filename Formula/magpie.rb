class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6274/magpie-cli-darwin-arm64"
      sha256 "641caec17e48ba1a4a143c559e7a9637098bef5494bb4d2834da610fb82cfc0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6274/magpie-cli-darwin-amd64"
      sha256 "5dfa148538f977bc56b4b472646842a7ace7a02da5758c9a5f551beac4ea2ffa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6274/magpie-cli-linux-arm64"
      sha256 "cefca3292f7c2b2ec43786e06b077da657bc5ba04b8c680ae66d43b25957cd46"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6274/magpie-cli-linux-amd64"
      sha256 "9c3ea6cc8f947ab76266bed67cf44ae5541e85d2e2513ae5b8526970cd7f16db"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
