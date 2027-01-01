class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8207/magpie-cli-darwin-arm64"
      sha256 "b780b9b1f6fe8dbff4da1ea015383316b1d0cf0e239b91623adf7441bfec15dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8207/magpie-cli-darwin-amd64"
      sha256 "2d6ff7cf43daae534d988ebd0126dcb90fce819cce4a14157918641e9f4f29bb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8207/magpie-cli-linux-arm64"
      sha256 "26ea4ccd66bf9fe118a657d30850143efd68a70105688b45c3b88d2baf34746e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8207/magpie-cli-linux-amd64"
      sha256 "37185ee5f62e8d092be47a15553998b73d793728621a4c8e6847bf9a1dde3a38"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
