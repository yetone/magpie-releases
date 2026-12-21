class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7010/magpie-cli-darwin-arm64"
      sha256 "6ae108e1bfc303e0c5b1f0e5a4bab2f6137bf231e826515c3e1c60fedbc9a4b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7010/magpie-cli-darwin-amd64"
      sha256 "000e8640e8cba3c3d14a162b0affd8374f476c0d54e877f3af065d459963146a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7010/magpie-cli-linux-arm64"
      sha256 "263a3ba8b9a62e9e659ea7bab8406cf8486d3229cab610c73dc7392cf946c24b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7010/magpie-cli-linux-amd64"
      sha256 "525b15167ce57611838538b0a24f0a1d8820592cf300ca985ed96865e184f402"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
