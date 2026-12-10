class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6084/magpie-cli-darwin-arm64"
      sha256 "1a4ca3d13e144ecbd3bdda799c3c0200eafa1f203034f3e14a0aa8a987d33fea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6084/magpie-cli-darwin-amd64"
      sha256 "2dd76c5a2870b8f3b09072d4b0e7b51229ac04754d179e323fcdf09533a68aff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6084/magpie-cli-linux-arm64"
      sha256 "23d7f10a7ca78938b0c7bfbb8e22b5c1f0be061887630da94f271bfdbbeda6c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6084/magpie-cli-linux-amd64"
      sha256 "05942af3e2f677955a812d60d6d12d7ef0759a68d3f0c3ed3d48fe4fb412df69"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
