class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7201/magpie-cli-darwin-arm64"
      sha256 "1249a587d9386ab1eebd73746f61205746042f7ac4b73b9fd2b11c6ada818479"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7201/magpie-cli-darwin-amd64"
      sha256 "0552b59a43e83158531fb647dccffc2de8791507020e36a42d1a659359152d97"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7201/magpie-cli-linux-arm64"
      sha256 "630be08b057137ce6dae6bd11de552ccd7b01d628e77d885a7627af9b78a848a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7201/magpie-cli-linux-amd64"
      sha256 "a47f4dba79316d8e1988f74f695ba41b3d1fa6e5e9aa6c6c21fc15b2d45ebaec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
