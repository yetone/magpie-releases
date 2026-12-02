class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5363/magpie-cli-darwin-arm64"
      sha256 "148f6013946d7ce1de7917ecf162696a578b36390f33054761d24639314ff0ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5363/magpie-cli-darwin-amd64"
      sha256 "01280b87fd31e4a2e863be97d076d7347acd86fcb89454805dad96cb7966526a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5363/magpie-cli-linux-arm64"
      sha256 "18d78e7211b1dd7e22caf01b06430b9371a4241f0ed7a0027490b9b6650066ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5363/magpie-cli-linux-amd64"
      sha256 "fbd3779e16ab0717a11aa3277ab2437afe636a004d494d17d907543bd25ddb64"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
