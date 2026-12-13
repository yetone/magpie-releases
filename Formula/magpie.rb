class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6348/magpie-cli-darwin-arm64"
      sha256 "30c567436e283afa1375280ecd425bf964b0a33c8450f03966a882be173e63dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6348/magpie-cli-darwin-amd64"
      sha256 "9a929ce2ae3ad01d4687af7057b9a0e8cb20a83de6ba8779a481e1c0ff3a67e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6348/magpie-cli-linux-arm64"
      sha256 "ebf2f46b6237eeae5c2d84dfa7356cafad3bec968c1bc3e3c6f644a4ac4167ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6348/magpie-cli-linux-amd64"
      sha256 "fcb12439d5f124b06b94fffe355105801ae344e317e14758dec32df435b4b0d5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
