class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8099/magpie-cli-darwin-arm64"
      sha256 "224bcb7f0b5e711834612fc6e74f254684c7227944330c81b41233099d0b3978"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8099/magpie-cli-darwin-amd64"
      sha256 "3f327da0e7107a2b9f717dd1d0c404cb3d14bf875f0ae8e1c1b2216da3dcac3c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8099/magpie-cli-linux-arm64"
      sha256 "77fc01f047e97eb0cb3739c089aef64cf9af5d7024c6d40238f4c9a3c57f5451"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8099/magpie-cli-linux-amd64"
      sha256 "c97ca1438a30ade7741d7750435a104b1f1e0fdfe9a7a3137afddbcb61c7fcb1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
