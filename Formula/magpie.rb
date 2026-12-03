class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5474/magpie-cli-darwin-arm64"
      sha256 "67c540a6dd266e61036e7e04fc5818d5e4dd5b5a0f7559497574829ccef42a8e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5474/magpie-cli-darwin-amd64"
      sha256 "4c0bf4cec09a3bada27035a803472bd9399c028a54c8f280d641452fa8b95213"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5474/magpie-cli-linux-arm64"
      sha256 "9453a9a66d18285adb1c2007d162343c0b6f42aee4a342abe6fa709bcc781afc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5474/magpie-cli-linux-amd64"
      sha256 "1fc64bcfbcec4c5eebe9d26a7c2f151c9cc373852b8ef98684dc8879a4a6a353"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
