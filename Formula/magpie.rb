class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7960/magpie-cli-darwin-arm64"
      sha256 "a57ed9cadc0aa62f989410422c416c097c9dd79b6201c599ebf0fe920d30e379"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7960/magpie-cli-darwin-amd64"
      sha256 "b6170993d08900e3c0fc638d5b288b95ff6d8c6aa8e388a0c8bafc8d63bef422"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7960/magpie-cli-linux-arm64"
      sha256 "82b8a9a94df879f3073d12190383c6a92164b29bbddc4276763e242fb8ddb723"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7960/magpie-cli-linux-amd64"
      sha256 "2fbad382e2b43f8db703dc59096365e08d849a095d2f8602bf02f00ecba08b58"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
