class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5104/magpie-cli-darwin-arm64"
      sha256 "fabec716aa9f56c69e874faeaf2d2486bcd058e545e44c4db1379fe871e2f8cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5104/magpie-cli-darwin-amd64"
      sha256 "76b526f94e7d0c4678efad35251ffbe68f36ed445540b2069523f6cd5d08f301"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5104/magpie-cli-linux-arm64"
      sha256 "3f48bda9153e791ccd7d95404fc3e530aa496834b62ae4464fc42de67eaae948"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5104/magpie-cli-linux-amd64"
      sha256 "9abaca582fb4d7dfef2394b0b65a5c1ade16f03fd268eea1753dbddd20058b58"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
