class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5156/magpie-cli-darwin-arm64"
      sha256 "8c929ce07d4f56f4a58edf3e81ad8eb8bb5d8371a8a19e3b2d803bd846031ad9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5156/magpie-cli-darwin-amd64"
      sha256 "fbc49d4dbc9f82b15ebafe68ceea4ccb7cd62343f934b7854eeca1cc0286e7b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5156/magpie-cli-linux-arm64"
      sha256 "bdd09554bedaefb75a383b3b3b00b92d39c0dc307065c05079ee569f7f6229d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5156/magpie-cli-linux-amd64"
      sha256 "42fdb385271cfcc5cbb7cf3896c74eaa8e6bec60065cb007f2025c8ab1afe3b1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
