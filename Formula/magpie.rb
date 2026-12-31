class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8128/magpie-cli-darwin-arm64"
      sha256 "63ee478e5ba38b2123011047dcff39950915f41f3f1482a31dc2b5c47564de97"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8128/magpie-cli-darwin-amd64"
      sha256 "47d3a61ebb44adf5d0bc8cf574c0828e8204f36b304f9ad121eb78bb230a3f2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8128/magpie-cli-linux-arm64"
      sha256 "c5d858712db4115be7f52b79f5a6c61a1bd628571cbe511ba91df144f8e12277"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8128/magpie-cli-linux-amd64"
      sha256 "9cd495e5746a760093a91432cb6cd46d7e8724c53e7e99040475435a8c7df783"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
