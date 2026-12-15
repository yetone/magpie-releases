class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6545/magpie-cli-darwin-arm64"
      sha256 "70fee7e67a48f6a7319c22bf99d4f003426ef9c42b2e03098a4e6b669cefaec0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6545/magpie-cli-darwin-amd64"
      sha256 "381bb0b624baf51e9a20dd00f36b71823160242f768d090d2e7f2f35b24f773d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6545/magpie-cli-linux-arm64"
      sha256 "5473944881c273ead08b9c33281faf6a8d21faaf0313086d0efe3d0a569ed35b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6545/magpie-cli-linux-amd64"
      sha256 "be67f162766ad61dd1e2683cb04067a1b8237e2f2ee771ae9e098308e833c53a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
