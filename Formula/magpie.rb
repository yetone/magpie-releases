class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7051/magpie-cli-darwin-arm64"
      sha256 "2e255956630eb4f2ea9756b57e2702aeae18ff5f1d7fbbdf9b7c52159846f3dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7051/magpie-cli-darwin-amd64"
      sha256 "435878f6b77b444fcbd3f62387a702401617dfcf4ed9edb24adcf6b31555f728"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7051/magpie-cli-linux-arm64"
      sha256 "7ae9e6915fb26157f320f92c721f7b6262ce7486ea4e47509f28a8825787ba6e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7051/magpie-cli-linux-amd64"
      sha256 "13f36d7acc5116a871aee0023931a3b52a4dbea0dfd51b0c6c8ace12112a91dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
