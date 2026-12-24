class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7485/magpie-cli-darwin-arm64"
      sha256 "3a8fa0576c811e6b1e277b2ab8a375c0c63e24bd99a909f6a1887174ff1334fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7485/magpie-cli-darwin-amd64"
      sha256 "13871c5baffec12e75a21aefb30b5ca1992bf5a53cf5a9e077bee50add4e5d77"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7485/magpie-cli-linux-arm64"
      sha256 "4468dd1da1d4a6c9e8328a469cba39c2c8549fe066e74023ebc26075a5cc5786"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7485/magpie-cli-linux-amd64"
      sha256 "c58bac96205c06d81d74ea7d081892848e2ff9803c6fefeb204ab0cd9dda3ded"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
