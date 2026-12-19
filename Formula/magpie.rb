class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6773/magpie-cli-darwin-arm64"
      sha256 "c792421cd70a41d004016f4048c3a7aedfee1eb471ede74559a5ca44b122ffb5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6773/magpie-cli-darwin-amd64"
      sha256 "70f22c36ed211536a4856cbaddc06fe936b25cb9f9f26eb4d6888fd8dc82905f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6773/magpie-cli-linux-arm64"
      sha256 "61f122e152a828d2b647e4fa67b60e7bf04f215df9cbdd08c4c717d527081d41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6773/magpie-cli-linux-amd64"
      sha256 "fe124c42da682dfa033cf6911e72945316b65c79fac0b5f062bdeabf5f584671"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
