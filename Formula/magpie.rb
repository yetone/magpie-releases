class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7615/magpie-cli-darwin-arm64"
      sha256 "df13dab76ec4893ec07697d4f043278b8736407e76eef8b0f5c5b7b71bfb2509"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7615/magpie-cli-darwin-amd64"
      sha256 "60d43daa4a754adc22a9d9680387655f4065d9ab6cfb3e6e5125eeb653dbca60"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7615/magpie-cli-linux-arm64"
      sha256 "ef6a5134b2e88ce5421218a46ba6996797f01cdb1578926c3135f5cda063fe11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7615/magpie-cli-linux-amd64"
      sha256 "e116077dc71366b65d478fe308a23c9bfa9ae3b3f1e63a038b7749760385bf1f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
