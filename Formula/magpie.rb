class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8028/magpie-cli-darwin-arm64"
      sha256 "e0f9ce31649267eb5b86d97d887fc614e9b39621677ab247635660e2ed1a8c0c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8028/magpie-cli-darwin-amd64"
      sha256 "1e86a061a62ae4ba4c45d2519208c4e927087a7f07dc6dd256a625b7e1b32ae3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8028/magpie-cli-linux-arm64"
      sha256 "960b881a14ed2053f464f3cdb14a3a4931c67a8b7a300cf8c29d0b8680de542c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8028/magpie-cli-linux-amd64"
      sha256 "35d6fe1ed1c4e1c282e71c84355a011adfda8c06df49af50d87dc79e25ce951a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
