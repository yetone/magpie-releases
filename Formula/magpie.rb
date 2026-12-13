class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6361/magpie-cli-darwin-arm64"
      sha256 "4a0148520c330fe373b338fda9f6e6d36f0527aa6a3b74e6c80c3cd29446b12d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6361/magpie-cli-darwin-amd64"
      sha256 "2465cf403aa3311fb98d5787a25f3538f2fb28188d13efc1b7e82ac5b1f49302"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6361/magpie-cli-linux-arm64"
      sha256 "dbe553406da53b72f83485d8a8bf936b33a95a78c69de76e42cea6e35ed4475f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6361/magpie-cli-linux-amd64"
      sha256 "36b06e01dfec5b55f060941d1df812fb354d0dc317ea028de0549caa612fd863"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
