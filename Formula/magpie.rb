class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6540/magpie-cli-darwin-arm64"
      sha256 "5bd68d708fe7045527b6b01972fa77b4a47042821d420e0e331d102862a03efa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6540/magpie-cli-darwin-amd64"
      sha256 "58d0c3c1b6b88d643afbebf1eea9aabd22d4bb23718e138bd0592965f5a5d20e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6540/magpie-cli-linux-arm64"
      sha256 "8177128b62f9115fec55d6c7498959c0ff00ba84f6dd9d54739984957de779b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6540/magpie-cli-linux-amd64"
      sha256 "4cf0a3859bd06104ba533204425a457f7e069d6de10acc836e00dedca477b997"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
