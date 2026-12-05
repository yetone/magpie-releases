class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5752/magpie-cli-darwin-arm64"
      sha256 "79f9cb8bba0351c1a340fcd9e71ebf0c5e7628ff8b3430c05bbf446c46c284f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5752/magpie-cli-darwin-amd64"
      sha256 "6fe432a1244c8a1198e9aedad895cd78e0d90b97cfb6e218b71d35bc3110c940"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5752/magpie-cli-linux-arm64"
      sha256 "fd6d51fac1c64e9584c408681ec7894a7add6285420b7944eda61219cd0a1cf6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5752/magpie-cli-linux-amd64"
      sha256 "3483105b03a0c1d095d388ecb539a57b9521408bb3eef4c44a8cdc0767e21e0f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
