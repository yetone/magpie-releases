class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6676/magpie-cli-darwin-arm64"
      sha256 "e4a678ecd850983ce3a7b81b10937022890de6fee8ec023827197acbadba8ce6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6676/magpie-cli-darwin-amd64"
      sha256 "359398cf56c5c4139f28a1e205bfd4ffe7f7d5a4d265a3fbcb4246d5d2e8581a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6676/magpie-cli-linux-arm64"
      sha256 "7f4cd16b4c06b4e637cfc9e12702b3785c39ba8c0ccb1c3ffb28e1ac416d9dc9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6676/magpie-cli-linux-amd64"
      sha256 "e034e06464eeedb8ee95072a2bc9272e7830d84106f8994038339505f1d2c8f8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
