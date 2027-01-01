class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8192/magpie-cli-darwin-arm64"
      sha256 "284e286747997ac0595d54e8aec602897b86eaf625c697ce52afdd925f7c94f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8192/magpie-cli-darwin-amd64"
      sha256 "c7d7860c5289c6ae1aa529fb6004bf4f9ae76e8d4e61575b8bfd2925aa9c055a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8192/magpie-cli-linux-arm64"
      sha256 "c86310d51b056194436b08763ea30692cf7b46327ddc7098e52d0ec1bd5ea51f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8192/magpie-cli-linux-amd64"
      sha256 "46b12728a885fcd09eb30a42fafebded6745ddcf3cb683e6e07c450beaa6c9c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
