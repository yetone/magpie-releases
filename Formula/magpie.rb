class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7715/magpie-cli-darwin-arm64"
      sha256 "634398b084c84f2a86d2d5e9b302b154dd9f12c59dc31501d9e96cf9d1e31eb6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7715/magpie-cli-darwin-amd64"
      sha256 "bdb7279941c7ab3eabee683f052b1cee5953126597d39266137ff2290b6be6cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7715/magpie-cli-linux-arm64"
      sha256 "536659da4f2c397d16a80b46fab8bfe927863480ad5cd69a7f1678fe1579d47f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7715/magpie-cli-linux-amd64"
      sha256 "d5d6b0e1525fece7b8638be7ad402bda2ccd20f097d2479197a2cdb1b76f15a4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
