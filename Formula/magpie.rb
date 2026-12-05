class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5765/magpie-cli-darwin-arm64"
      sha256 "9585c533b45f2ab0b00e5cd06b7da24a673c1552aeb4454925ab2841207ee99f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5765/magpie-cli-darwin-amd64"
      sha256 "08bf58684dcdb6496dfdfa7cdd95c6775622aab7a226871624c0588a4e2c9536"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5765/magpie-cli-linux-arm64"
      sha256 "96a913d18329a3b5e4bf3a7386b2cbcd8c94fdd1841b0edbe54f4035135afb52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5765/magpie-cli-linux-amd64"
      sha256 "bf3c59f7d09b3d495f77e2af00eb19daecd2b27de27798cf5fdd8030a9dba6d1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
