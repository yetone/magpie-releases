class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7181/magpie-cli-darwin-arm64"
      sha256 "cd7d3f2090bca9f86c2d837b8398dee41cfadefbd695d782d3c09e306f4b149c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7181/magpie-cli-darwin-amd64"
      sha256 "fab65ce095bd1207453bccb6eca8ce15be8763a4470c261fd1f8ab9b73f47027"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7181/magpie-cli-linux-arm64"
      sha256 "aced93bf874b5dcd97d5c228c03f276e3eabb90e4a28d27cc4446898c8d25282"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7181/magpie-cli-linux-amd64"
      sha256 "d7a1644b618c5447d6b74a70f694a1ba5e9a3c5438577804ac4657ae690e80b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
