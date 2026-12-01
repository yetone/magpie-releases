class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5264/magpie-cli-darwin-arm64"
      sha256 "0d0b54df22641a4948ca6ceeee052b6109d5b48b2ae924fe0d03a91a53bd2d82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5264/magpie-cli-darwin-amd64"
      sha256 "6f0486e2c28fa7a9691455611941c501469b4a0add1a05064f1cfdb694b490f9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5264/magpie-cli-linux-arm64"
      sha256 "a3a9b27592ffe25e6abcdce0dce05ed9a6d7cc32a105f34d4f93a0ab2a899c9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5264/magpie-cli-linux-amd64"
      sha256 "1fbfde78c9cee5f8213ab7569b23a097cbb02b0a6cbff4c0b77f20b26002dbec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
