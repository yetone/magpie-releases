class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7801/magpie-cli-darwin-arm64"
      sha256 "de6145260d179759f3400bda4492816312bd4058a41adc1ebd09437d83b48737"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7801/magpie-cli-darwin-amd64"
      sha256 "3849ca434d10798082d4a70411ba4c779f7b7d7f3a16fd525012cc45d34e471a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7801/magpie-cli-linux-arm64"
      sha256 "b3a961887b0405bfb94a93948dc956f4233776048c8b6053ce1a8561f3ba5d89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7801/magpie-cli-linux-amd64"
      sha256 "78e74ec33ef07cb28c39027014f467131439841c3bb814e89adcc63e94338ac3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
