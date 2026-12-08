class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5925/magpie-cli-darwin-arm64"
      sha256 "aa204689af34243b985c551a337ddab97532fa128a95206e325dcb0852859fa4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5925/magpie-cli-darwin-amd64"
      sha256 "94b1e8548e07b09a2a6d6dca7b3c2543c82777ba6f7fe7d6b671588ca8c39ae3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5925/magpie-cli-linux-arm64"
      sha256 "3fb67e627268dff7d7210bc99c39408cf92a862cc6d8fb02dbd48f6601221229"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5925/magpie-cli-linux-amd64"
      sha256 "67bee6da276b5f271016d70bb40e12bec870798de619cd7c3f7a089415088afe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
