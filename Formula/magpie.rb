class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6712/magpie-cli-darwin-arm64"
      sha256 "6b5f0e3c14baee53725f14355c8180976e2680248fe8486561e72dfc90a6b2aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6712/magpie-cli-darwin-amd64"
      sha256 "15b21471a9332a90dfa20047e5e447d796c443e4600e6bee12a34e8a8102f7c2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6712/magpie-cli-linux-arm64"
      sha256 "652274e39acf9e5586dd67bcd1a964541610d487d53ce383d1282461bd962dbe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6712/magpie-cli-linux-amd64"
      sha256 "c8f6965ace884a67289f817f481bce68c2a82fd4fcf0a4a7ccb0531905cedeeb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
