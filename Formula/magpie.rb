class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7368/magpie-cli-darwin-arm64"
      sha256 "bc4c2b07235e6f532936788a9bc8427d1bfba4493ac8667e0c70eda8490faefd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7368/magpie-cli-darwin-amd64"
      sha256 "4a6b142c46b6f73caa674531505ed2cb3ebc77c4a43cbe5a12df4ce46294af65"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7368/magpie-cli-linux-arm64"
      sha256 "bd4212108370287fbf3ce6be7f8954350379b5f392a544e00a578a11152f8643"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7368/magpie-cli-linux-amd64"
      sha256 "1530bb0833b39fae15e8bfa40c306a98223fba809559add61962539051040fa3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
