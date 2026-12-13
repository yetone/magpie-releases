class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6414/magpie-cli-darwin-arm64"
      sha256 "eab3473e6128a896a7d0226e01acf6e2e8fca3848095b76e86fe19ea56e45b35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6414/magpie-cli-darwin-amd64"
      sha256 "403799fc7cd5234a5b5c1f1b36159671f8994d056ab31ab2d81b43a17778f063"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6414/magpie-cli-linux-arm64"
      sha256 "3d47897af57b43954b2b70c5dcbdd2293f86865eb969f9e84364870521b8e5bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6414/magpie-cli-linux-amd64"
      sha256 "e365d2b39caed79a7704ed7566352bab209ab12f9ea150f7f34d7719c8c7361c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
