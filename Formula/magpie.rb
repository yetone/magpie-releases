class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7800/magpie-cli-darwin-arm64"
      sha256 "836b7bc38e7b1cc53084450465c5c303cf5e09357ed5e876aa8509e7c212f6db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7800/magpie-cli-darwin-amd64"
      sha256 "bf7209680056aac6452bac090a9e7ab26c8d261fefb0fd2978c57d6dbdf2192b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7800/magpie-cli-linux-arm64"
      sha256 "77f752ccd176696412e66ce64db48b84dc1ff828786f472c6b2ce48dcc063330"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7800/magpie-cli-linux-amd64"
      sha256 "66337806cf7dd9f6ce00d9b66912748e811bb8384464c6b0c429d5043563983e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
