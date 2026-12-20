class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6951/magpie-cli-darwin-arm64"
      sha256 "e9a50b2e82f834601f260f80be137055f17ac9df195e1ae1ad8baac8bf37ca90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6951/magpie-cli-darwin-amd64"
      sha256 "6e602de693844f14d2fec66709e9ce0a0e36ad30a418b18c8cd8e7406661c822"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6951/magpie-cli-linux-arm64"
      sha256 "a1adce7c0bb8faa6979c1f99d8c6b44293a963c9cd78331c015863865986ab03"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6951/magpie-cli-linux-amd64"
      sha256 "9c10bd0eecc8294973f5df154d9df573b2bcf83ee84b5c25783a4c58d8918be8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
