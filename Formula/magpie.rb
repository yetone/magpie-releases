class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8143/magpie-cli-darwin-arm64"
      sha256 "8fd4320d6f40f1df6bcba41f78c4b5c97fc97b2fe128ef77f0e0acfb4f725a85"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8143/magpie-cli-darwin-amd64"
      sha256 "05e07ee28805c389d4adad5fa3dc8a7431ecac6e59d0e26025c596c5f0a41179"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8143/magpie-cli-linux-arm64"
      sha256 "1ac51c2d175c8b83af4547a937a3cbe99a6059481622028720719987c576365d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8143/magpie-cli-linux-amd64"
      sha256 "7c395e96b2da9f09d0d24a0ea3b9392761dafbfd66000ee78a2ac5a6859986c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
