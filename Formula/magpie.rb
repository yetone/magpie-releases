class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6499/magpie-cli-darwin-arm64"
      sha256 "858ad2f479f809f671c8ba735e9855aecf15240e18b612a482b962bc5b4e7581"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6499/magpie-cli-darwin-amd64"
      sha256 "1a79ca7f6ec2f5cd744e311e68d1864a31dceeb3a38b7465c83da9d3a0e3d39d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6499/magpie-cli-linux-arm64"
      sha256 "48c484c95e896f51d76f1a06e667cf3394c065ad061c7aa71ed29ec0b569e03d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6499/magpie-cli-linux-amd64"
      sha256 "9755c919fc70bca2a61af919da3c29f45b2bea57f5bcfab7d067a3f120fa16e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
