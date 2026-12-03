class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5557/magpie-cli-darwin-arm64"
      sha256 "5caa7b4074a71a33233281719258cd9e7ff4c37d31030dc12f1b3cdf63b40f15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5557/magpie-cli-darwin-amd64"
      sha256 "5c889903b78cc25e2c0098998212a8e93db1379ddb1b801235df67ae5b51f733"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5557/magpie-cli-linux-arm64"
      sha256 "4ddceb22101702788cf1ec6afbd79bd00bc95230fe23cefdcc46236c11976a1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5557/magpie-cli-linux-amd64"
      sha256 "ba7355a71ae27a69ddb2a382f8ff6e2123712f7d855257088952eef4c380c4ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
