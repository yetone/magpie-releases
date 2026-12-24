class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7331/magpie-cli-darwin-arm64"
      sha256 "f3c48e6e947fc1e62e2d63a9776ecc55b651d196cd90f3185b252827b7b733a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7331/magpie-cli-darwin-amd64"
      sha256 "360c0ad2941b00bdc9a8d038c8633d2e4ec23c23a151be00e3e369280b8b4387"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7331/magpie-cli-linux-arm64"
      sha256 "ffa81f4e8284b26d2a7db08515bc6e8cda0dc54b4443675b30fbf245905714f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7331/magpie-cli-linux-amd64"
      sha256 "2bf971f06d2d85ac78fd316215d5ba0edf1ddba68614ec26a718623dabdeecbc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
