class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6518/magpie-cli-darwin-arm64"
      sha256 "dbb41fbe97ac04fdbaabe791c4bb0049c1174d03c2b03d2489a69ab73a171c02"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6518/magpie-cli-darwin-amd64"
      sha256 "842a9aa2002b51fcf0ce735e4e387763c31c9221950e14b7bf501544350beea4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6518/magpie-cli-linux-arm64"
      sha256 "e4564d14470a4c1824766ef0bdb4155a435ef388425c4694ac86115adc3b1290"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6518/magpie-cli-linux-amd64"
      sha256 "ed566c9fa2a0aec8a6845331c0efae978ec5779ad51938e71ced2c41b66da5a8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
