class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5990/magpie-cli-darwin-arm64"
      sha256 "65059acb0e2e9a1daa27004a0bd0fda83314b580135cea8c548efb6d55921975"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5990/magpie-cli-darwin-amd64"
      sha256 "d275e69329256d04d64fa63c693642d6715b67786bf238fbeb96e0ed93ee3201"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5990/magpie-cli-linux-arm64"
      sha256 "9ab1825cb8d8a8d28ca045d11e2f4eada3901ffec8b278595f19c58aaad6ec17"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5990/magpie-cli-linux-amd64"
      sha256 "e97e24755119a69491d9cb79a96f0365046752c25e7cf5f5bdd5dcad0374fb5f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
