class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6272/magpie-cli-darwin-arm64"
      sha256 "96d74f2a9f5963557701e43acb5cefb280f00a51551bf058357f0c4c85ef5fb8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6272/magpie-cli-darwin-amd64"
      sha256 "20c37853cd27b09f4bd54c58f4a68a067ffe2b550fd7d06e863c2c8bac4e207d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6272/magpie-cli-linux-arm64"
      sha256 "aaee7f5821a4dce8b8ac931811eb6f3a8156e737e41b2534037bc91312339903"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6272/magpie-cli-linux-amd64"
      sha256 "3462897d54ae01219950ab5ee83514102f4bda5d0312c47f146af8a1439d6c08"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
