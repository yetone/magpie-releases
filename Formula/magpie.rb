class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6356/magpie-cli-darwin-arm64"
      sha256 "776a22e3699438fd73e48cedb97f3588e167469dbc79fd66b24ad53105ebdc61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6356/magpie-cli-darwin-amd64"
      sha256 "62e3ff7f4c4622927c55e988fd4bfae17a80adc7f12573d6eba596bbf1692651"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6356/magpie-cli-linux-arm64"
      sha256 "233a761cdb6a35cdfad133559b51b874f6b3e64f9b7ec09d887fb3c2215dc742"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6356/magpie-cli-linux-amd64"
      sha256 "a299c6beecf970c43813be038635daee74b10d7a777a294377ab2b8d390b7a39"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
