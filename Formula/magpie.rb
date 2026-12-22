class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7104/magpie-cli-darwin-arm64"
      sha256 "84e573d6bc785b22fe4222b03f1d67a708726c95cdc2b1eca00150e3243770da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7104/magpie-cli-darwin-amd64"
      sha256 "60278b45dac8340e81329eec574dc6041f297ce94131861730139e4f16e04100"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7104/magpie-cli-linux-arm64"
      sha256 "e5ae1465c440a6f010d0a8b4b70184447c71760c7caab10f76b0fc4fe836468e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7104/magpie-cli-linux-amd64"
      sha256 "7e7051c2c0e47e703db2ab410f9c062287c164ea64deec5e536fc672315473eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
