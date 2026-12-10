class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6148/magpie-cli-darwin-arm64"
      sha256 "06137175b1ffa01088e1dd962766265e795f6c2f44fbc27416a215692755a2cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6148/magpie-cli-darwin-amd64"
      sha256 "4af878368462f27e10943311fcd030dbb3ee2688a7d08b26a11c3c3af924dd2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6148/magpie-cli-linux-arm64"
      sha256 "a47fe20f440bf783bd469672c3affe3eb388f3dd7d9360cb9134d8c1baad0855"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6148/magpie-cli-linux-amd64"
      sha256 "2883021293f23a0baa9276ca0142995c0b5caf023c0c0e9c13c048bdcbcec1f3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
