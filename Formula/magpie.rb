class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7522/magpie-cli-darwin-arm64"
      sha256 "2fb3d79afb6266db3aa5b6db0fc84b60fd93a03e5cadd52e239891885072ebca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7522/magpie-cli-darwin-amd64"
      sha256 "4b392d334652b1ddbfd0da2163bf57725e0ac787f3b51159a11f291e877b5b99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7522/magpie-cli-linux-arm64"
      sha256 "0f9e6ddf9ae15b9c37d6f5a11c1d714e7dd3d411abfc18352defbaf72cf0f84e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7522/magpie-cli-linux-amd64"
      sha256 "9ecb51db7906da5b638387033c6a136afd23c34d4056d8dd9ea8140f0a2feb18"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
