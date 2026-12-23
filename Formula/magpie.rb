class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7186/magpie-cli-darwin-arm64"
      sha256 "bf745217e34f504b4b38288f9c3dd33f12e5c758e96dde2652b2cb8dce337996"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7186/magpie-cli-darwin-amd64"
      sha256 "7af0980bf4b467fac74f06652152904e02ae856c026013d436cb42397c9dce2a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7186/magpie-cli-linux-arm64"
      sha256 "bda44cfeb87466407269a7de91e6ad5cae061c8844b827d3aad72fab94230d0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7186/magpie-cli-linux-amd64"
      sha256 "0ec6a2dededeec1723059321550697303a5afeb7b4ec2232ca642e5ba0e3a18e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
