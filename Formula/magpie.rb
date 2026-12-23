class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7306/magpie-cli-darwin-arm64"
      sha256 "06804722344520d6408733607051253feac42562155be889747a9b8c66a11535"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7306/magpie-cli-darwin-amd64"
      sha256 "9f5c87097f62172afc39174ead8f04003d2d876e6bd5038789e5a0a7aa77344d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7306/magpie-cli-linux-arm64"
      sha256 "e91edf38c505eee42b45f115d47ffb9b727a06a529efacbb963679a0c2393d7c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7306/magpie-cli-linux-amd64"
      sha256 "1705f5b43b6c917655d7a0fd17c2d4325391971fbf962a52b0ffca977beb91d0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
