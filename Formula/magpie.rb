class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6827/magpie-cli-darwin-arm64"
      sha256 "44f3c9554a4c949dcf6e39f6e2dcd00d6946d96ec7f9e618341df9b900488048"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6827/magpie-cli-darwin-amd64"
      sha256 "50716c6ab9bfe55d9fd4b15affbb8e97d021535d0577692df4a069d8fad0726a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6827/magpie-cli-linux-arm64"
      sha256 "003954de626e97e8c970c952993567dbcd7c00432bc607ecbec8d9840eb92407"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6827/magpie-cli-linux-amd64"
      sha256 "919681ce2429dbebb3bd5397caacccc05ce16ec09e6961481ce7b9618ed54cc1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
