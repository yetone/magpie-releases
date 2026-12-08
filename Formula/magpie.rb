class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5937/magpie-cli-darwin-arm64"
      sha256 "54c774a28138bae3be774d18e653b51785a66e1607df539f6e2571ee6c82236d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5937/magpie-cli-darwin-amd64"
      sha256 "08219ab932eda1b30db51e8cfb9b0c35062fde712803b79d0d8490db33d4b3de"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5937/magpie-cli-linux-arm64"
      sha256 "23cea20d1b12e732a24976ae9e78f04abf2e120136c4212c7cb17d42f48b7f9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5937/magpie-cli-linux-amd64"
      sha256 "4592cb8701fed7d8534ed6c9459d63584b261dc56a2118debe0a685583e07d91"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
