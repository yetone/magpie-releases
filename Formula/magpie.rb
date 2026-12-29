class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7944/magpie-cli-darwin-arm64"
      sha256 "11ba49139821e5171520df81721b46fec7dc05445d6986a207c589a258cb2bbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7944/magpie-cli-darwin-amd64"
      sha256 "15d1f0b3dc350787a62d2c85b394c309ebfa20abf7ada55d79931d1dc4e1f924"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7944/magpie-cli-linux-arm64"
      sha256 "e10aa9a9b63a60b7f6eaefd15298df0a615ceda1b3c75dc63dbabaa70495b292"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7944/magpie-cli-linux-amd64"
      sha256 "5f59676e482e849e0e75c7604cc1869106ecc3282f7aa8db1ca0fa215b7ace2f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
