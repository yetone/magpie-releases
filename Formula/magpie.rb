class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7340/magpie-cli-darwin-arm64"
      sha256 "b33a05be4404888254c4ebaa1ce966078f9ab7b5b6567d7349448c32859aa77f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7340/magpie-cli-darwin-amd64"
      sha256 "36d50c758541e31bf25edcac2f53e4ae685a681eadbd1770cccab8235e554234"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7340/magpie-cli-linux-arm64"
      sha256 "ca7092a74023d696ae23f31b247a45b3229c28174b44e34ae6c03b60c8f92904"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7340/magpie-cli-linux-amd64"
      sha256 "7bb1bce46e9cb327d02e9c20bc28c6cd7374ea0666d457bb253ca5c4b388f16a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
