class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7028/magpie-cli-darwin-arm64"
      sha256 "f03d6770b4bd28b333894dbd23114cbec389d237eb83736366d3a869dc75f804"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7028/magpie-cli-darwin-amd64"
      sha256 "164a1f075f57b49d8c9f3c5a6938f11de2fb088d4cb8f7eadc97ffb4d060e2b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7028/magpie-cli-linux-arm64"
      sha256 "a5a28a98e26205e49e511c96b57c2c2813dbe5d4eb33aa1bd148354a192da918"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7028/magpie-cli-linux-amd64"
      sha256 "49ca47d8f581b4bb817c2e5866457ec68012e970dca03c67d55b8d4d48de6bcf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
