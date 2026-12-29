class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7946/magpie-cli-darwin-arm64"
      sha256 "ded198a27af009161e4dcc37495cadb18724c5c7417e1a634cbe98c925d545d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7946/magpie-cli-darwin-amd64"
      sha256 "46f3364be7bd676f1ebd9681d271cc29b591c3180cd3e94ce80d0b9d697041bd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7946/magpie-cli-linux-arm64"
      sha256 "883e2ed832c4f6b3f0e1b1e36962fddbb1a152ec45d22f552d94cd3e5f761ac5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7946/magpie-cli-linux-amd64"
      sha256 "49af63aad4b7861e6a461c717b0ed9e16198dde1f666665cfe5f1111f50b1bb1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
