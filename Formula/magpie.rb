class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6296/magpie-cli-darwin-arm64"
      sha256 "6db45669e98d48053a7b8a4c60812330ff79690d997ac0edbd8bce8ed0fc2eaf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6296/magpie-cli-darwin-amd64"
      sha256 "97cdf088cfbe14c285e8827056dadb9328334d9cbd57bb3b4097e713008a3a4f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6296/magpie-cli-linux-arm64"
      sha256 "3c446bb624e8b1dc0df9aa71c06b5710b726c82ac3080089ce1bacc39b71aa18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6296/magpie-cli-linux-amd64"
      sha256 "01baff7e7af90f5dc97a1dcb53f6e7795e0b7fd8c3cba9962f7710493891b5c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
