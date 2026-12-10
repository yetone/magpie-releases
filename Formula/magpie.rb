class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6081/magpie-cli-darwin-arm64"
      sha256 "4dedc533451aa0d254b34df73f52e90646d58f8997cafc481c617aedb352ca5f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6081/magpie-cli-darwin-amd64"
      sha256 "01595a30f5ecd4e522949c5e22f61590f0a4bcbc98bf76f44de5be221d77e034"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6081/magpie-cli-linux-arm64"
      sha256 "8cb8c8fd4a7f6205ab0973997f13ac7e87149c57cfc67a7ab57c0a32ff799eff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6081/magpie-cli-linux-amd64"
      sha256 "a4c8c3bbc5c0f0f448bfb63e9f7973431811571f86d77378c206dc0f7d95136a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
