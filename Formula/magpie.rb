class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5667/magpie-cli-darwin-arm64"
      sha256 "d72c75115dce16afd7592804b45225f5c3b1358090f65d089c0b0df07845cefc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5667/magpie-cli-darwin-amd64"
      sha256 "5b9dca217b0421dde5f0c6358eec81abcdd55819c759b1289cdf4532255a4554"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5667/magpie-cli-linux-arm64"
      sha256 "7f3b0efcec8642e2e80c318094b49dace6fd3c7784eb88d03210744e782212e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5667/magpie-cli-linux-amd64"
      sha256 "ebd798a5f9744c1cc4d5ca11fbbceec4b2b84f7cd45565bcd0a87224a2405ff5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
