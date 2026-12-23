class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7184/magpie-cli-darwin-arm64"
      sha256 "0b64b371b398b93cb42caf1882abe183e31f5ba92edc234850ee5b0460434a25"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7184/magpie-cli-darwin-amd64"
      sha256 "bfabe3becbf02cb2feb8a6de327b439b8a13fbf448c4215f31313fa02361c0d0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7184/magpie-cli-linux-arm64"
      sha256 "036c6276d649da37bffbb4cc4bf849149627810e41c0de05b46c084ee3ce2f84"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7184/magpie-cli-linux-amd64"
      sha256 "e2a229523e7b7df205abf93b25680e829d04ddf3a5e5d51f7d38b06d5aaf081f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
