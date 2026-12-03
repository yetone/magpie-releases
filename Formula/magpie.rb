class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5463/magpie-cli-darwin-arm64"
      sha256 "81e2cb1335ff0391993ddc4cb76ea64431631dee1d322a561a3b6a9a22b92073"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5463/magpie-cli-darwin-amd64"
      sha256 "7be101ad32bd646ef8ebdd183b443c7e4429bac38955796ac5d249b936d6b1fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5463/magpie-cli-linux-arm64"
      sha256 "a412341fe6d58b17e31067f70f0c2c7da8238dbef006b528b35914c36863a568"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5463/magpie-cli-linux-amd64"
      sha256 "81a7764fc13e3a3475001e43524952d9406cad592c4bbffb24df0fe4090cd0e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
