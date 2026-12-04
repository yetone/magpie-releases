class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5652/magpie-cli-darwin-arm64"
      sha256 "d752c84f93d27bdd5edc5f866720ace7c74359ce115f1f0a62f914efc20e0f12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5652/magpie-cli-darwin-amd64"
      sha256 "914cd902810e60cd4472be58dea0be1b4f036df66f9e77719e187a9f9e0b4e2d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5652/magpie-cli-linux-arm64"
      sha256 "101a59426981a1ac3297867a99461e73380ed5ac4197e9c72304db7c12f5902e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5652/magpie-cli-linux-amd64"
      sha256 "86a3f6a291b7acbcbf92d2213a552d2c0c48a0a256e05ca154494cf98b7e29c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
