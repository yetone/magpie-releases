class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6314/magpie-cli-darwin-arm64"
      sha256 "3bbc489776bce16f92b5d25420fb196a98e0e27d40ac09b3b4e93981424f2742"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6314/magpie-cli-darwin-amd64"
      sha256 "34e22be7d5bf7ce5dad9e4d927ad67b392889aaee5895585b55e3cc333f4e84a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6314/magpie-cli-linux-arm64"
      sha256 "5e15c133ac4e6663728ee0e331bc4fc2e6e53e9b0da78c49a59ed05b7074f79a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6314/magpie-cli-linux-amd64"
      sha256 "ae632c9f87a0f0a9f38c96d6cf0c022cb40c118843c43ea82cb53a713ddd21d2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
