class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6107/magpie-cli-darwin-arm64"
      sha256 "b487165e620a9fdac65c28665668ea1908d5a52fdc2232468f5304c98b6bed8a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6107/magpie-cli-darwin-amd64"
      sha256 "defa0496ed332c54cc487a8edf0511b424bd0fadd886c479a56122236ebb6332"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6107/magpie-cli-linux-arm64"
      sha256 "3772b8ec9fcc523ae2c372ae5d8848b9698709686b4881e0babecb4137bd8fbb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6107/magpie-cli-linux-amd64"
      sha256 "e85cc3980b709abf4198bc3dc2adef0553b147a09cd1cb82a28b073c6cf0a32a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
