class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7637/magpie-cli-darwin-arm64"
      sha256 "06c3ed92ff1607ff420cf0028854d813a81e7a344aa2f1dba11f96efa3e96b45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7637/magpie-cli-darwin-amd64"
      sha256 "04a04e455034c0574fd18ba834ea00686fef843866c7051e60449e073a901072"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7637/magpie-cli-linux-arm64"
      sha256 "f97b43e0654b6c09b9de6b7aea70187ca51786058f4d811a47f266170e0649c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7637/magpie-cli-linux-amd64"
      sha256 "455a528fc8052dd8227c65c478847421f48d78fcd32102455c1a4c2e8c20266c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
