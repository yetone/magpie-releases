class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6588/magpie-cli-darwin-arm64"
      sha256 "326b1c4e3f12b0129c8680037e61e1d9b8b3c9d1c5f4efc89dbf859d9a5a6851"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6588/magpie-cli-darwin-amd64"
      sha256 "ead0d7ba9c416372b08ecef31d8bb6cc02879ae25d6e35c82a8ce8cef0472eae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6588/magpie-cli-linux-arm64"
      sha256 "00651846bb571677b047a847c5e20bf0050958a78e3c1b051051cc2023cc0658"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6588/magpie-cli-linux-amd64"
      sha256 "f515aa6fef9c8f7a046a5fa7763bcb49308cf052e995563ea6bc7b6f296ace2e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
