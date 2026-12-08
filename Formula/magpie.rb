class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5976/magpie-cli-darwin-arm64"
      sha256 "9fb0c13163c147398dadd84dc3a0ab5773a43943907e81c1477e954c9b1782a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5976/magpie-cli-darwin-amd64"
      sha256 "56aac80a843ba2e33aed7b89edb201409d94f4eae11d5586daa5dfd0d2a66bf6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5976/magpie-cli-linux-arm64"
      sha256 "20d2e56841ee221586a7893b97f69697f449e2fae55ee6cd9562abfe70497c27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5976/magpie-cli-linux-amd64"
      sha256 "93dd223445aa44d02719cf065ec3c654c1efd88a1c3edf345e5dc1a2536d37ae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
