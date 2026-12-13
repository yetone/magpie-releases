class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6388/magpie-cli-darwin-arm64"
      sha256 "898ba21cc6314bd324b5c4e6015bfdcfcca3e3345a9523c9d44a3099d8031998"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6388/magpie-cli-darwin-amd64"
      sha256 "4c8276a5e36c9865100dcbc8d2d422c0727b065e1205e3310b0fd42c2ff0ffef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6388/magpie-cli-linux-arm64"
      sha256 "e7b2613b0be79065495d862edbf8baa69e8d29dc05bbc5ea1daa160a5c6b5ddb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6388/magpie-cli-linux-amd64"
      sha256 "784e089bce05fed0c75b9dcf5b6954cc8d3d2f364d9befa254a991e4d1183dac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
