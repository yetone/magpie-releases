class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7333/magpie-cli-darwin-arm64"
      sha256 "9c5572ff0369b52cab6b6edfeb7a16823843cf34828144c08922da3377bbfd65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7333/magpie-cli-darwin-amd64"
      sha256 "2ecf358e92b39c2b2480f251ba58ddeeeeabff5ee2d6864aa9338f145b024738"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7333/magpie-cli-linux-arm64"
      sha256 "eb13548d59820e8e004b90e4ddd2eb021964535e17ab0a7cf6bd7367ff0585cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7333/magpie-cli-linux-amd64"
      sha256 "efe1745e5769a989bc14ee2bbc723807e55e2e35afd7448dd98835f2c22648b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
