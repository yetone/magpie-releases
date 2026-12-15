class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6502/magpie-cli-darwin-arm64"
      sha256 "ad608f9719ee02b219aef46602c17ef26bfd6a2be51f254d8b97a73817e41df9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6502/magpie-cli-darwin-amd64"
      sha256 "84d9fce0c6283e7002dd9a267e55cc8dbfb15e0abe252985e4112f57e2849d0e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6502/magpie-cli-linux-arm64"
      sha256 "75b9c247cce44d3c45d4a31e5b324f97838ec67641cbf30a4a7c3ff8b18d31ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6502/magpie-cli-linux-amd64"
      sha256 "9a817d761f6eba21aead5cedb0f393fb5be29c74f7f31b2e3e9353a39a7bbef1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
