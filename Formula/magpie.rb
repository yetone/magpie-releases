class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7198/magpie-cli-darwin-arm64"
      sha256 "4abaa29667beac0603a2fecf2b116dd083c2d522da737ceef2af2ce295eeee4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7198/magpie-cli-darwin-amd64"
      sha256 "07ba5ba02368695d270d5f206e61d1aad84c31a19b798f44cdc0543cfbb0069b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7198/magpie-cli-linux-arm64"
      sha256 "6c0137410879b17b94946b7a6436384071846db6518d809601ae830277cd0b52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7198/magpie-cli-linux-amd64"
      sha256 "8b59a3fe285c421e7c33d15247a05f9e540bde3baca1eadbc3c5c577f155ffbd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
