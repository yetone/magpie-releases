class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5275/magpie-cli-darwin-arm64"
      sha256 "f51dc3eddad64550af06fbe6bde4bbd93420dd83f77369163c2aabde09a47daf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5275/magpie-cli-darwin-amd64"
      sha256 "064d35e1db8b1229bf9f70f89c86bb56a6f7bbb77aead392c5df63ab6d8b6c31"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5275/magpie-cli-linux-arm64"
      sha256 "1c2ce4be1a5693a9a0944c25c060e09731f910129db998b0023432cf800715bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5275/magpie-cli-linux-amd64"
      sha256 "876f473809365aa187224c35f1b6ad8a731c3df68b8f12579ec5f309d127818b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
