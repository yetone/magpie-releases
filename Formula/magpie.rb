class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7050/magpie-cli-darwin-arm64"
      sha256 "b367a08f9432479c0639f06e245f518664fce2cea9bd964df16152d27f39e92e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7050/magpie-cli-darwin-amd64"
      sha256 "8823e1e9a955f6e7d67035d5cb85dc871327c7b6fb43b58c073052c44aec2262"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7050/magpie-cli-linux-arm64"
      sha256 "645a666136efec783504ec4ef68be3ab770561f89300091f57816bbdf832ce34"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7050/magpie-cli-linux-amd64"
      sha256 "2ae33ee8c81469344d51177a36902a26ee39872673b15a2e0cc511ccbd343906"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
