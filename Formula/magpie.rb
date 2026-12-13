class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6363/magpie-cli-darwin-arm64"
      sha256 "4fb4b1e99c1e0fe59f76f2de9f0e38e5b7550ed28aa08185577d0a96a85cdc95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6363/magpie-cli-darwin-amd64"
      sha256 "c831742f9bc966d6e69836b5b8ce2c66c34e64b68e18ce8a5523a76c898f7c8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6363/magpie-cli-linux-arm64"
      sha256 "cf4863c180423e550bfe8fa1497defef29eb4aefdbc8c32b199625ed574bfe91"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6363/magpie-cli-linux-amd64"
      sha256 "c82522efcd904a65243eb0b09f07b4a8136d96376cb1bde3edcf28627bf7cadc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
