class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7026/magpie-cli-darwin-arm64"
      sha256 "2599fdc720470a0f359ddaa66b6c90640184e260e346f551b2d0289121bde4d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7026/magpie-cli-darwin-amd64"
      sha256 "5633cf77bf9b35bd97d0f43138e9c9c9186be95b6302d57117a682cb8effef64"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7026/magpie-cli-linux-arm64"
      sha256 "6947116a47e7727ab9ed7cf778abc58593de4d173c65e478394aeff1496671c8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7026/magpie-cli-linux-amd64"
      sha256 "399f084617af084b08c8fdc0297bf0da0ff1d39da16188e594bef3ba08f7faf9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
