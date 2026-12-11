class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6222/magpie-cli-darwin-arm64"
      sha256 "ea00367e4208ed006d107c64b5613e9746b1adc34c3cff40e240209c5754d8d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6222/magpie-cli-darwin-amd64"
      sha256 "3635b9caa13de23d96d8685a018f5ef29dd82d2b2696f4aedb3bdf3fe23e4c19"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6222/magpie-cli-linux-arm64"
      sha256 "fc57f45eba41b4aad1e79bbcdbb9cc54402495710bb6867c3590853fa11beb0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6222/magpie-cli-linux-amd64"
      sha256 "6de5f828129564301d810f5c34a6b8ef2db0068b1fac7ff4c9f29397e544d2bd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
