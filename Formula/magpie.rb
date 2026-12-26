class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7733/magpie-cli-darwin-arm64"
      sha256 "22addaf05b0c567b04549ff27d8646f454da4b795227346265d4be26ede65b23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7733/magpie-cli-darwin-amd64"
      sha256 "5f7a8289d43a74b0ddbd5c4ba5a3c630bbec3bda6281b7fa0cfc992eaceb101c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7733/magpie-cli-linux-arm64"
      sha256 "9ac99be070a40624d987e923f04cfca7a0105a16e7578b094717f31757eb4277"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7733/magpie-cli-linux-amd64"
      sha256 "71f02a4e23d12f1ee4d7c59a2c9a5fb2b2fa8f6e48543168ebc032b407ec9595"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
