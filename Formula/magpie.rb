class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5285/magpie-cli-darwin-arm64"
      sha256 "940c16b4016faf18ae0066c15c698522fc80cf7fc7d7acdaf3e53f85b0c7c59b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5285/magpie-cli-darwin-amd64"
      sha256 "eea8ff50e707814a396d627d32df7ac1b7322b2ab4d8f1aa897fc5e9ee389bd6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5285/magpie-cli-linux-arm64"
      sha256 "1688c71244f436fdac557a572cc2e4531f5a68f7181db62180a13da376b2cd77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5285/magpie-cli-linux-amd64"
      sha256 "fa74fb61e0a6041b4c0fd678f64b43fda6629f6f890a4afa38de73a5afa5cacc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
