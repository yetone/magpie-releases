class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6957/magpie-cli-darwin-arm64"
      sha256 "6e9f526bc592195be80e354622b9d3defdb0ca322b7190547aaf6291e54c56fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6957/magpie-cli-darwin-amd64"
      sha256 "f63193a0cbfea5810ad05ada5c48a19bea58acd00b4fb9861e4f3aa416b4733b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6957/magpie-cli-linux-arm64"
      sha256 "7f1e5b9d116f3344a6ef7cdce3c3a19c6f9f4f637da949119a244cb4549b649a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6957/magpie-cli-linux-amd64"
      sha256 "f07bc4925080a280ebf34ae2ccf3b3dd713de3da9b44ec752997d760c64b4dba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
