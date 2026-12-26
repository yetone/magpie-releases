class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7709/magpie-cli-darwin-arm64"
      sha256 "9cf07820b8458a2df8e3a2f71ab9969f61d587556893d380e9b1ed753007ae3f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7709/magpie-cli-darwin-amd64"
      sha256 "fd45e080a08eabf4601e020871bb6611ddc837347344a239888ab8041100c68e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7709/magpie-cli-linux-arm64"
      sha256 "9d40b751610839103865c2df9c2036523a5999a9c4ec5bcd341abfb44a96ad8a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7709/magpie-cli-linux-amd64"
      sha256 "6dcef19fccba5433f64bcb17d1366c702ab862bb27a8b43b58a3af77057287a8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
