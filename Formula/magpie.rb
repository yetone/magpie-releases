class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6599/magpie-cli-darwin-arm64"
      sha256 "45e360345f04c34427683954bfb663e0a29508a6425a83e4a6b500c468bd6930"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6599/magpie-cli-darwin-amd64"
      sha256 "3a053f8993b946b7282c3dd28d3929b8b525768a3ce6854b045c63e0440c689d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6599/magpie-cli-linux-arm64"
      sha256 "2e6ca778ec3a40d99c508036d880f900381c213f47c8704d371702ead274ef84"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6599/magpie-cli-linux-amd64"
      sha256 "7880792ecf0a120856d8c11481a9f4a159966a534522ad0dbd5722f0bf152b14"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
