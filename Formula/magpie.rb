class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6669/magpie-cli-darwin-arm64"
      sha256 "1c74937e68b28e841add1b17dfc9711fc6056d1116803b99703a8f450388a209"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6669/magpie-cli-darwin-amd64"
      sha256 "2fc230eb693a7720d649173206143a073c9ea4b4e35a7617cb09bc164c1f0060"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6669/magpie-cli-linux-arm64"
      sha256 "03dabe506cb4740f04c20d086b4da47d58881e84ad34030f5c5612f7be201f47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6669/magpie-cli-linux-amd64"
      sha256 "e263dc7f34d6ae22edfa8af27160d4017f34f4b4648f59db6492657204fd0b71"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
