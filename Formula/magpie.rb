class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7768/magpie-cli-darwin-arm64"
      sha256 "1cac3a74cc9373091b7d83edfdd0f9ad0c5de4386588258957980bf682a4a9d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7768/magpie-cli-darwin-amd64"
      sha256 "e9f92043e0cb502beaf4af1d10bd8d106a5a0743dddc843d0a66d7158f089030"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7768/magpie-cli-linux-arm64"
      sha256 "845ae3c6f9c4a761f4bf755b6febc375ceee1bf3c93e9430957c757d1ef72f1f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7768/magpie-cli-linux-amd64"
      sha256 "7f31ea52523c671f99551198ab416d0269e20b940f629244853135231d6e5f41"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
