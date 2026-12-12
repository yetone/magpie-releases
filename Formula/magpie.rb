class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6297/magpie-cli-darwin-arm64"
      sha256 "6ddaa7a8d5e46d07451ee0a6909be349c50f9ff6420c046245d8faae4aed3c69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6297/magpie-cli-darwin-amd64"
      sha256 "5d1a7d899ba2b2e2e6699d489cd1cfac0ad1eb769bf6336cf627ea1c595fc8e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6297/magpie-cli-linux-arm64"
      sha256 "88bb99b2cb6345eae6e999f50eb5720f8a02553fff683ac7cb73a056794fdfc0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6297/magpie-cli-linux-amd64"
      sha256 "dac8f3a70ed09deb32dbdfbf221fb21fdeb4760e3207b9335cace68991f7a22f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
