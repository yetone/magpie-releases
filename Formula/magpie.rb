class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6369/magpie-cli-darwin-arm64"
      sha256 "796cc6181346b8bf116c72f0784b187e47a4e277bcea5f2b04ef4ecc6af3cdd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6369/magpie-cli-darwin-amd64"
      sha256 "d4b022d2cb5aa350fe98a736575e00d035c5744f99601cb429803784ab2c4901"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6369/magpie-cli-linux-arm64"
      sha256 "eba109e40a6e36c7cf2d206feb7e47c6f4c5c093b9e731a27987a2e1fd159905"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6369/magpie-cli-linux-amd64"
      sha256 "5be19f21be178ec13bdb240e1ededbc439cc7fc7fce13909fdf0d50bb0936f0e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
