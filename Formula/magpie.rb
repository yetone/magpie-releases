class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6268/magpie-cli-darwin-arm64"
      sha256 "27e7fdc6253ff7a7b9e84cb8ab8a6b98c8f67283be89d35f3e1cd74f93705903"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6268/magpie-cli-darwin-amd64"
      sha256 "60669b8ab58d65fdb184860c7d35f98716f2525ebb0a5843607462be598b1fd3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6268/magpie-cli-linux-arm64"
      sha256 "9249406598f4f137259d9a20820db6310ed3dfc358c2563f191a8c43c0f6e7b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6268/magpie-cli-linux-amd64"
      sha256 "95483f310b2324ac4015e3f10f2b0340610b8bd12c1669e159810821dd1e462c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
