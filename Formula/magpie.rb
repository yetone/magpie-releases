class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7517/magpie-cli-darwin-arm64"
      sha256 "86490de362d76682fc57b472ff6cdbdc208a3eed8c07c2b500a8cbb0db0327bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7517/magpie-cli-darwin-amd64"
      sha256 "dc893b801c0a8a791160e34ade4ca92de69d8109361660df961ac4ebde6209fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7517/magpie-cli-linux-arm64"
      sha256 "b512b2dbd68ad895ed488bde64bf031b9b23f10cd6932a66f0bf147ae0e3c992"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7517/magpie-cli-linux-amd64"
      sha256 "aa8066fab16fbe223d173df74fafdab6d7b8782bd4ce1530a2b900e4339df186"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
