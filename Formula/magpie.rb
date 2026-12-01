class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5250/magpie-cli-darwin-arm64"
      sha256 "c6936a83f2a88f7e252d659caffc4e855c56dfa3f8276bc1477eef7ed343ee37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5250/magpie-cli-darwin-amd64"
      sha256 "79c030669d201dc71c5433ce07934385c2e7e2aabb710d9e9d377bdffdf875b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5250/magpie-cli-linux-arm64"
      sha256 "0e0262a5564a8719c6ff2a96bbc1abbb9fea88e0263faa97c1b8e27c6ddb6168"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5250/magpie-cli-linux-amd64"
      sha256 "9478fa201e3a157b48dc113cfbc45155742011c3313c2974682007e61d7fe00a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
