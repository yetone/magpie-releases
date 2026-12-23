class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7154/magpie-cli-darwin-arm64"
      sha256 "60bf7a96f63b9aeaaca00df689d35391cbb399f55c6e5f41f42d5674af369287"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7154/magpie-cli-darwin-amd64"
      sha256 "cb75bc6e52fe57534f35cda355af7dcedc94802965f4ed1d366325119d38e8af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7154/magpie-cli-linux-arm64"
      sha256 "b2c9de43d7ec3a2cbb6d66040e3c57de709f2066ea1989d611027a5472ab5b3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7154/magpie-cli-linux-amd64"
      sha256 "ad75dcbf5ec1756629b933578659627476de9deeecad331d98d80c99f6145403"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
