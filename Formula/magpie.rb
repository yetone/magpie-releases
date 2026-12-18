class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6661/magpie-cli-darwin-arm64"
      sha256 "1db341a27bfdd3ffeb72eef9c1d4899f1df89ad497c0f0455a308451baf57619"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6661/magpie-cli-darwin-amd64"
      sha256 "7493ee0cc473ed37ce520ef4c6d507ea0237cfb6f75b5e0d52746c73ed6c4ca6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6661/magpie-cli-linux-arm64"
      sha256 "843e6032668f550cfadddac99a0734c187f2402bf6f579bc79e405e9139f0bd8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6661/magpie-cli-linux-amd64"
      sha256 "49bdc21f14c0eeb2a984e572f0faf7bb54a8099814fe85590d03211300971dab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
