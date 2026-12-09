class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5982/magpie-cli-darwin-arm64"
      sha256 "c167cfce2f3f1a4f7e982268fc70482b16e24e41b2365bfdecfad2fa8f9c0619"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5982/magpie-cli-darwin-amd64"
      sha256 "50dfed611d77f2a61e5a1fcd3b22370c50e6b31ea168ca09a093f7a0438c53ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5982/magpie-cli-linux-arm64"
      sha256 "52ccc699e6a4516ee44fb40b68e7deb518f1bf222383d586c31f4174f5ce8e24"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5982/magpie-cli-linux-amd64"
      sha256 "3242341c73f6ec1e53b8051b8bc2e83bf75db88a2017d5ba57e876a7d86921ba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
