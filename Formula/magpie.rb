class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5472/magpie-cli-darwin-arm64"
      sha256 "b4be47198ebe648696cf56777a8cfba9285a79479b03263d65e711d67d7d599f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5472/magpie-cli-darwin-amd64"
      sha256 "ab18bd70125e173bcb4b699b01b7e5e897528feeb54f2da6139856c4032c7903"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5472/magpie-cli-linux-arm64"
      sha256 "7c3be6bbb5d9d137f8acd2a769e54f2c5501d9a647d12f3f7ff4db7b545c3de6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5472/magpie-cli-linux-amd64"
      sha256 "3216f0847d09f57ee4fa4231e93f80bae38b510f65f451d7865bf03a0f5f8192"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
