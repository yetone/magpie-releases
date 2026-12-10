class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6121/magpie-cli-darwin-arm64"
      sha256 "023e8240ab7ee59ccac0bd7a674c11e7f9c3b3bf218f22f4399d5a6dbc9cd239"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6121/magpie-cli-darwin-amd64"
      sha256 "73e5007b945eeb48d3faf1629a40b5640840a361931af1e981663ef45e6ffaa0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6121/magpie-cli-linux-arm64"
      sha256 "561f7c454bfbadf675207d8958fb71eb88aa30a8d7498e832febed035c3fce3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6121/magpie-cli-linux-amd64"
      sha256 "9185d1e325f0cefbabedef2a444c0d2429c81d3a2def71a3ae7edebdf8346a85"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
