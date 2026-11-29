class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5093/magpie-cli-darwin-arm64"
      sha256 "86da9c21f42598ae8017dfad91a03d480ed513b70a5ff23e7d1c7b74da6aa38c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5093/magpie-cli-darwin-amd64"
      sha256 "307d5162304ade753c8496386f38e8afceaab90cae7eac6d82880d4b0ead57b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5093/magpie-cli-linux-arm64"
      sha256 "a5a8b9e9b20562bfc75e6991ad30319b94506ed7af8b61af7ece50e548c47ac1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5093/magpie-cli-linux-amd64"
      sha256 "c3767f87a5b010149e0b654daafeb45ff4ec810e84e56cbb72b47d4a3e207eb8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
