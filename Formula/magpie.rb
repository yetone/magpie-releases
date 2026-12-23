class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7301/magpie-cli-darwin-arm64"
      sha256 "f3fb053c2fd8a0b7eb93f6d77ef262fe29ce46bed8d5820abae5a4c1d86375a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7301/magpie-cli-darwin-amd64"
      sha256 "79111c5438691abfafa731d1d2e0799a505414f7da1d221d7e464fdd288c9ba4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7301/magpie-cli-linux-arm64"
      sha256 "e5be71e8fb313dd547f2778e1e399098dbb1c8f1ae04523e3beb719b25f5036c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7301/magpie-cli-linux-amd64"
      sha256 "525947e8368f6fc1ec30d87de09427923ce42a5089e91095ab59adb7240af0a4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
