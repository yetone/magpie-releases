class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6593/magpie-cli-darwin-arm64"
      sha256 "b20c86ea59ff3b559524fe669cff834bbfac9b85e53b6d5ad256d4f44bdc0aa5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6593/magpie-cli-darwin-amd64"
      sha256 "b057a79827538a3ca5da4d9cce1efb32b97977a2fdbc5bfc03ac789946a38136"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6593/magpie-cli-linux-arm64"
      sha256 "e3d1e28b8da38b9713f168b1960ecd125eaf4c4388ae4101aa52966991454bc1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6593/magpie-cli-linux-amd64"
      sha256 "740ea9cc6750948b7ad53ccfd4fb87f4a01fdd869a9560f73be797da5286bb11"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
