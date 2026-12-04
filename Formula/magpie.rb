class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5676/magpie-cli-darwin-arm64"
      sha256 "fffe5e3c020f0244ee6b6708db1bc5b8ab297f743b7f1f6f11794ee1bdc6433a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5676/magpie-cli-darwin-amd64"
      sha256 "1e21c43e6ab9242e8c360e52dfd60189a78e81ab506172f43b24a684cd69bc4b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5676/magpie-cli-linux-arm64"
      sha256 "8b8fc81300bf43dbe8c5667b8c1b51b2a3b1a7390b9e6c045e276a34f69c24f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5676/magpie-cli-linux-amd64"
      sha256 "7769ed0bf76d999a461037e43d29ccfa3a23238b363ebac9080fc87e41002544"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
