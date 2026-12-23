class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7290/magpie-cli-darwin-arm64"
      sha256 "6b6bef4d91e6a0662d969c0b683c1689b8a81d35ac19c87751a188fcd4bcaf6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7290/magpie-cli-darwin-amd64"
      sha256 "75cf82b4b9b61fd5fb72fd53bcfe7fe16c080c05608ea58991acf1cdb036935b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7290/magpie-cli-linux-arm64"
      sha256 "c4e5f1d489d63520d264e9f58de823445ca10fe04092573e55c5b90de498ad9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7290/magpie-cli-linux-amd64"
      sha256 "3fda194fb66715d89a52039339ebc2a678ac1178d3e5d38fcae787a93ae7c572"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
