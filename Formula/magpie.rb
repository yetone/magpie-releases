class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7649/magpie-cli-darwin-arm64"
      sha256 "96d20343f4fe814e813672307ded9c0abbf96bc3ad2fec33bee9a3415cffd13b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7649/magpie-cli-darwin-amd64"
      sha256 "d62c61c4a5e711e4cf76f7a577cf46afe0c560f09c9d3215b5d6fd775d6aeec3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7649/magpie-cli-linux-arm64"
      sha256 "a05c27acadb45037588d206d9b3fdc57cf69ae2ce00b88a22b5bf78758681532"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7649/magpie-cli-linux-amd64"
      sha256 "e4257009dfa8078d23fb9db11293a5897c9bf5dcdd94c03c4552fce36abca199"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
