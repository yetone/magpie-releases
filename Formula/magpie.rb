class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6857/magpie-cli-darwin-arm64"
      sha256 "ea9e90e65f1d9f9866289dd90563697b7501338609a025f7f1b4339cdff79fbe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6857/magpie-cli-darwin-amd64"
      sha256 "c4968796b7b3eff7757059ad8709ecfa912f8bc9cf808a6cab2c80d9136ee248"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6857/magpie-cli-linux-arm64"
      sha256 "708a1f1a3f1f9eb4cc5d4266bc3c73653cdedd57835b1f358961af148564b18e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6857/magpie-cli-linux-amd64"
      sha256 "67c9c45417d168679ea97c5a94a4ab052c38493dce11c726d9b96fc7c29c6194"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
