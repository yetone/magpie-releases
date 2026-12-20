class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6948/magpie-cli-darwin-arm64"
      sha256 "865aade511730b1834e54714c571649ef3fe489f4ec8a68dd36a642b01d91e02"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6948/magpie-cli-darwin-amd64"
      sha256 "5eb7f5adf29397524017c54adde60a192587a30e7fb5352bb75edbd1cad42daa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6948/magpie-cli-linux-arm64"
      sha256 "01c8c3ccb18457235b56ce6a68d53c60b711c6fd938bb1e09a44e79d11e272f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6948/magpie-cli-linux-amd64"
      sha256 "f542804c6a818f380ecbf07072e3adb9c310886a76c98ca6ff6cd3254e3a9744"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
