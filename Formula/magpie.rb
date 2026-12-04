class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5582/magpie-cli-darwin-arm64"
      sha256 "38dac8363dd1ce1725c5dd28c5de52a6fdd6b5b6bd1a933c9de24c33c0b937cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5582/magpie-cli-darwin-amd64"
      sha256 "f5f0286622fa1a820243bf2d0743bc9d7e93dd2471839aee9e4a9a0a58cb046f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5582/magpie-cli-linux-arm64"
      sha256 "a732313bb6d11338c560aebb44bf94fa7275093e9b4eb21b9a8bb9aa1b691b68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5582/magpie-cli-linux-amd64"
      sha256 "a4cd77f64d934eacef76a7f233c9ca17c44cf9e6adaf0bf30edffa6586dd5d81"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
