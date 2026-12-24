class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7394/magpie-cli-darwin-arm64"
      sha256 "0f2d873649408999d5a08db0211d211da92254e5b9a0551246258cb8fb57cd6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7394/magpie-cli-darwin-amd64"
      sha256 "91a526ce9776526683698c1b0e17835464fb729bdfee88d017ce570835698733"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7394/magpie-cli-linux-arm64"
      sha256 "83c5749d311099e290b393c8e1101b1a6aa65807dbfd52a2268b05ce0c75a4c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7394/magpie-cli-linux-amd64"
      sha256 "875b39e0ea0c324cf1d295b6ec6f168b6a56761849858b5de763f4add238a918"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
