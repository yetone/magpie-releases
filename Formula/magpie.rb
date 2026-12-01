class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5317/magpie-cli-darwin-arm64"
      sha256 "c688a5b3be0b9fe13d5a416733856b517bbb2d6680f266e130b47a114d777bb0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5317/magpie-cli-darwin-amd64"
      sha256 "61d2ba4fbafbcf8eb58c576e0375f7ede758d3c2621bd042084b5c519ad01b81"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5317/magpie-cli-linux-arm64"
      sha256 "0d27a8f577eb6a6b01dbbb8213002dacfad7f9df424d0fd842a4e28fae61689d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5317/magpie-cli-linux-amd64"
      sha256 "6c48554d0451f1d0a5ffe496a42d4f9f0d839316d468d149de8d831af4d55e29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
