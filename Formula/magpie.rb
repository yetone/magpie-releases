class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5535/magpie-cli-darwin-arm64"
      sha256 "f5b5ed10ce481f4d0653adef4da7c8313ee06f8ba3fb9fd6e0b886528e3aeea4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5535/magpie-cli-darwin-amd64"
      sha256 "46facf3de6afb2ab8b779fe7eb7d9e16ecbfe1a2c8b7560c1f7ce23ab4c7e57e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5535/magpie-cli-linux-arm64"
      sha256 "ab9af8868c918678b873b759ae1395b7089edf13a939e323a920e5d7af94126a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5535/magpie-cli-linux-amd64"
      sha256 "be3b66cbaccd5f748facd0d0c2d73b8589ef1f8264a16c22b6aa545b1a480132"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
