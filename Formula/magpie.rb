class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7705/magpie-cli-darwin-arm64"
      sha256 "9ac5656c589aa6bbd212ad3c3097df57c91032ccfc5b7b866f3a317a8679d283"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7705/magpie-cli-darwin-amd64"
      sha256 "abe3e300aedbc5d45139b2dde41df71413d5d5096941d4756d96cd71ee7bc15c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7705/magpie-cli-linux-arm64"
      sha256 "f2e23a135cbaf4b85a26a35e6fdbff59b02ee275398c81601b939ac6579f09f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7705/magpie-cli-linux-amd64"
      sha256 "f708475f9f2177331be06fcb24acf28db11cc5ff1c13d26290f0c32a5b38faf5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
