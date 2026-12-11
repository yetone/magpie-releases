class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6266/magpie-cli-darwin-arm64"
      sha256 "41f34df3c0dc1ecebf7dbdb7b110e629498f1c9c4157c19fc04154829beeee08"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6266/magpie-cli-darwin-amd64"
      sha256 "c323c741337931fbf2a8eb535b098c052933404c92ea0ee91b5c628b4b593adf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6266/magpie-cli-linux-arm64"
      sha256 "74afa8072df669e9033ea20537f04534660dc68b16fe472043f3e727f81bbbc2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6266/magpie-cli-linux-amd64"
      sha256 "bcd2533ecdfdd4d5d58f35b915e66d4c6114d1b68e1a3b021548894353addebe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
