class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5981/magpie-cli-darwin-arm64"
      sha256 "bd9dca7564eeccae5c664dc2e506637d6b755a6cff699d71b1dae2f163aac6f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5981/magpie-cli-darwin-amd64"
      sha256 "9338cf67a319f55d13dbb7f68d2bcc53b56de2ecf6bc0fc8832c7fa1909c123d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5981/magpie-cli-linux-arm64"
      sha256 "31379f110938198ca892a562843e500e31093e82eeffdd9f9d96d788e3c9c0cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5981/magpie-cli-linux-amd64"
      sha256 "cef1c3edbf3812af6c8798791f2e23f026edd71b148690a1ecc71a10347c82c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
