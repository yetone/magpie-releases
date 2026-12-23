class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7259/magpie-cli-darwin-arm64"
      sha256 "69ef753989d24d9a8e74a359afba82d4884ecb60316a3d4a97ebbd304ee47444"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7259/magpie-cli-darwin-amd64"
      sha256 "0643460146ce2819dcaa2b5d842ba791f2a02f133110620677d76d702f916c1f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7259/magpie-cli-linux-arm64"
      sha256 "aecad28559826d85a7a872e56270a354963da6a5259f383672107b52a9cd0897"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7259/magpie-cli-linux-amd64"
      sha256 "dd03fa787d46b456a1e5433dc987bbd2ba24d34b278d69815ed4bdb08a055b01"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
