class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5798/magpie-cli-darwin-arm64"
      sha256 "8b1758754eba85cce7abcd020d3b169ad7e580e0f7b5271a7a88e356cdf2d448"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5798/magpie-cli-darwin-amd64"
      sha256 "d8fd9d4754ba74d6d2bb30cfd31e3c7ebf48c1dde20c436a2849e3e4e31d7c43"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5798/magpie-cli-linux-arm64"
      sha256 "f68edead539bdebed048f1d87bdfadc8009e4793b4364cb7dbde4d688417404c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5798/magpie-cli-linux-amd64"
      sha256 "b11651fd2bf2f9b33656e8d495f500ef318ce65ce3cd355f164dc5e228e7ccd9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
