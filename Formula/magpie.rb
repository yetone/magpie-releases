class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7603/magpie-cli-darwin-arm64"
      sha256 "b0a17f56f5d1133da2505d681e2666877444fff6600aa0f600971940a6e3065d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7603/magpie-cli-darwin-amd64"
      sha256 "7391a18eabf69b7a11e30a280d7e3e0433af39c3c9cc33d211a69fe0e38ac63a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7603/magpie-cli-linux-arm64"
      sha256 "69b70825d347d959d1672eb1e3e1ea989fba8231e7a15bc354a6b4adb6a02c89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7603/magpie-cli-linux-amd64"
      sha256 "b040e3cc586d3379c116178bed5c926fce35260c2335bc91a1c24a513073a533"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
