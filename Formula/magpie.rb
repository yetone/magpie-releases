class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6811/magpie-cli-darwin-arm64"
      sha256 "e921018710ba300a77d0733cfc65b884db90b811a85e5fb397b9635c201de7bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6811/magpie-cli-darwin-amd64"
      sha256 "2aa363acd04d8ecd81708bf31bc740cedc727bd26eb29bcc120f09624db28bde"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6811/magpie-cli-linux-arm64"
      sha256 "50813fea4507544844cdba768504c9ce05c05e320193638f9be6ca3ddb62b180"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6811/magpie-cli-linux-amd64"
      sha256 "fb5c61004cdf957328389a59c1c2836ebe14eafceb0be542d26a0bff4870cd27"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
