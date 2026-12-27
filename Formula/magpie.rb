class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7865/magpie-cli-darwin-arm64"
      sha256 "0836b6f701943a6d8b59bbba8fd7ebf6f91d485f1c391776dcbf7729695b07ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7865/magpie-cli-darwin-amd64"
      sha256 "e22557ba0bff28879d55ee3afe615b1a8c991e1c0c4c3fd3be6a17e742876b62"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7865/magpie-cli-linux-arm64"
      sha256 "47d20aec82f892124183e80daed8158c5f374e9b846b44d5b5c3aa04b58ad917"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7865/magpie-cli-linux-amd64"
      sha256 "ad6aa861ce0fef72ee05b06c86ace7a0eb34e7ee97d13d9bfaca5f9c4ca0297a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
