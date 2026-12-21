class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7002/magpie-cli-darwin-arm64"
      sha256 "8fc2938a793a7b12aa5955a36207c8a5810d4de390049c4c52ef243ab46679c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7002/magpie-cli-darwin-amd64"
      sha256 "ea9d31569910953462520e3264e0b159d5801a27a956b8c57925a031a96b87e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7002/magpie-cli-linux-arm64"
      sha256 "a1f710d951654c196208eff815da277c346046e13121072e6005b0d388910230"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7002/magpie-cli-linux-amd64"
      sha256 "970303350c1e2c0781cda006e36441cbd690c6a9eecfc54add27203bbdd50f22"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
