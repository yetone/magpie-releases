class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5962/magpie-cli-darwin-arm64"
      sha256 "ea686f3f97582daa5d589d9cff03d006d6aa768d7a4f0de4374b1365eae0acee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5962/magpie-cli-darwin-amd64"
      sha256 "84d9a606e22769d5477b83a47c46cf8b60d7b6481a1690a6d5abd45fde6e637d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5962/magpie-cli-linux-arm64"
      sha256 "a6d38ad8cf55ba42efcdb8f1efeec16f2f09958637f68e4613132d13fd5e160b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5962/magpie-cli-linux-amd64"
      sha256 "0dde77a0fa5679290ce377c482cb5572bff20147a5c548fa5ed9587fa5ac5912"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
