class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5369/magpie-cli-darwin-arm64"
      sha256 "f7e49e3513857156fbbfb4da4d62ac39c8c6c67c637094ac0b5b57dc7ec0282b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5369/magpie-cli-darwin-amd64"
      sha256 "ed75d992f5fc07bc9d6e03904cdcd832d514107309efaab115521dc2d573f72a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5369/magpie-cli-linux-arm64"
      sha256 "70c27d2b139a8f258577aea9fd13e695d19208f5afa91d8b51d6c64d951166b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5369/magpie-cli-linux-amd64"
      sha256 "e98f7674289acc363f74275f9548e23687896939f1fa2402f5e13513643cc118"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
