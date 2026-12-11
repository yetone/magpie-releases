class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6199/magpie-cli-darwin-arm64"
      sha256 "0707b3270db74ac2c6ebfd94401a76ec08b6e4c63dc169042eb59414fbd9c96c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6199/magpie-cli-darwin-amd64"
      sha256 "f36724244d5efcc57f5c88a2485fe37ba0963102eab4ef08c912dc33f7b2282a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6199/magpie-cli-linux-arm64"
      sha256 "f8a7a453f7d26bd0e3645c6380209cca1ed64bb44f8c18053f0a8ebb2cde1133"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6199/magpie-cli-linux-amd64"
      sha256 "5e90fb00014a1e9531fdae6af44ea291a2e79ced468fd8ca1cb193c0c8181412"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
