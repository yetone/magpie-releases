class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5755/magpie-cli-darwin-arm64"
      sha256 "b1b801cef3919ce27bdbefbfe66cedd7a67c660395e24120b2c29ad62a9bdc7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5755/magpie-cli-darwin-amd64"
      sha256 "809db89bdc2abe50877ad49636464903435db04597676a52cf07e5913910cc48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5755/magpie-cli-linux-arm64"
      sha256 "d27cc47da36005a898f8e5e114d0def7c6b70089f99bce9347ae065be0fde845"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5755/magpie-cli-linux-amd64"
      sha256 "897471f63145454e64ac6bf3db391a41c6c38af8bf2f58a87e407d04932549fe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
