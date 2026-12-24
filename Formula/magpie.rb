class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7430/magpie-cli-darwin-arm64"
      sha256 "978eb100ad8d5f2f9892a744975621dbefbc0748f1927be630e00035fa7c286d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7430/magpie-cli-darwin-amd64"
      sha256 "e5c1c9bc2c4122d787da62c4d317d697377d946be4d3fa3fb36e5fadbad0ee91"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7430/magpie-cli-linux-arm64"
      sha256 "291bd8fe156c3996c133ab4a3667646a946062065c11c73c6db01c6c817c7fa0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7430/magpie-cli-linux-amd64"
      sha256 "4cbb820ab4ab48c2685da752a652d0e9e3e988e55152dc6ba051329a5e1d6398"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
