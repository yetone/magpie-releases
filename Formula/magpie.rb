class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7650/magpie-cli-darwin-arm64"
      sha256 "f467ab7d004a5c79273fb4930a223388399fa2b9f3e8e0eeb678e6d04df3956a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7650/magpie-cli-darwin-amd64"
      sha256 "1ce51c379758cdc6efff92f11631cd775ddc2a0b6fdb337fded19543e715ed48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7650/magpie-cli-linux-arm64"
      sha256 "0409ab69eefbfabec071bf529390a014c2cd19aab32e9d154675b57a700d7914"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7650/magpie-cli-linux-amd64"
      sha256 "16c4e0822d478f86162b91f5e23dfd569461e412ee54797c6cea98a12095df7f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
