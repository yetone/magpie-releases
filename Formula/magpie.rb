class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6434/magpie-cli-darwin-arm64"
      sha256 "9c1435692cd80b7a08f28fa462bd86fbde4d0369ea8999baa56f61b06c94e1f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6434/magpie-cli-darwin-amd64"
      sha256 "fdffd8d95b3b735a075fe71169581205934ecabefbfecc78d484fad51253cf18"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6434/magpie-cli-linux-arm64"
      sha256 "f9ab6cc1738fb13ad1c62b8c24bed66af833ffb24b7b6a5012cf5a25768468d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6434/magpie-cli-linux-amd64"
      sha256 "67c365cc543d7cfdba6d042d942cc57c63d6d2fc81ef75c5e27a01cc0946cd8d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
