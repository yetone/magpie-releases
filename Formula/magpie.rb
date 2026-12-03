class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5508/magpie-cli-darwin-arm64"
      sha256 "7e5dde7b3ea9e73688b1b4b6283f9eeaf83ecfc7c31f97c9b66a48f2a6c584fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5508/magpie-cli-darwin-amd64"
      sha256 "4f9c6fb24e58446675488b03641e922d1dd1f61fbc1b06027eb0567f5f674738"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5508/magpie-cli-linux-arm64"
      sha256 "cc9c15eb439b0ae3a3d7c23de3a4e7d2ba8bd10c83705147942227c459bf22c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5508/magpie-cli-linux-amd64"
      sha256 "7a6b4bf899eee0c078dacaca13e39483e578297aaae4ef548242a7b753165e61"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
