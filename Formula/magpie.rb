class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7324/magpie-cli-darwin-arm64"
      sha256 "4aecd099d78caf95b45b248ebc54a07fee7f8b2ab5edc475f33931c8d1168ec4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7324/magpie-cli-darwin-amd64"
      sha256 "7014c09a293340252288e82e3e7a0e3665df5d4c735f48a8d2d82b020fc976b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7324/magpie-cli-linux-arm64"
      sha256 "c1efca52b1ddb41378b086787d671d301caa64687e3ad863cb5566c36e2c13a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7324/magpie-cli-linux-amd64"
      sha256 "a1216efddef70a80e6bd1891777d6d260172060eacad0754b2c537737e8ce87f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
