class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7085/magpie-cli-darwin-arm64"
      sha256 "8038aa71b5b9d8721fda1f27f9dd5c5551a80282ef9c23ae49dcf6e04c61b199"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7085/magpie-cli-darwin-amd64"
      sha256 "d9cdd40d9ba1d4e3e45aa8e1d9cdfe1bad44d9721e6605bb99e00b535ced99fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7085/magpie-cli-linux-arm64"
      sha256 "000d913894b772fd8061a33b2232aea7366fc8ac4b6fb0d5bc7d69f4f580559d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7085/magpie-cli-linux-amd64"
      sha256 "63796957276c94e0a6314c8ec4860ebf1113c39b44dbbffeac270ffbdc224388"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
