class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5424/magpie-cli-darwin-arm64"
      sha256 "7972a9c1548ba714b2484dc18f1b9aaf33717c1393f47b2cbab3c735933a4fca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5424/magpie-cli-darwin-amd64"
      sha256 "18d1a87b1258c24f470552953760894073bfb724bd94165ca7c04e8acff11c6e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5424/magpie-cli-linux-arm64"
      sha256 "748ed4bcbfce9f55227448257ff9f1655bb1b9630996009b0cb1c1b5a9e50685"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5424/magpie-cli-linux-amd64"
      sha256 "bcdca37e9423abf616d1e01de5cb1ab160b74c949c5793fab89dfda9bfd367ef"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
