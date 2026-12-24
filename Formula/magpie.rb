class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7418/magpie-cli-darwin-arm64"
      sha256 "d6b856a85c10898631fdbd9c8ddf1b468a12a77ea6b8e129cc06996928cc10cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7418/magpie-cli-darwin-amd64"
      sha256 "9dfb58c1f6c1bf6f36a4a428e1b0fc2ac15a531b38de2f4556d20615ba1e6fa5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7418/magpie-cli-linux-arm64"
      sha256 "d6325071697589d3a5aa39207b11f7fb4d314c693731b36c94bdd34dae235246"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7418/magpie-cli-linux-amd64"
      sha256 "98e4beb96e5f77e1a04450e1513424347fa4a1750a5c6ab8d003ce5d4f46fa6c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
