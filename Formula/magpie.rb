class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6312/magpie-cli-darwin-arm64"
      sha256 "f4363aa7b1099368b0ef3c0b8fc2870fe4abcf9dca8cd33d2ab5cce57d5f20b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6312/magpie-cli-darwin-amd64"
      sha256 "0d954a7ff1310b4f526c8ed207cc0f4f331f9d70e206d41a0963c8b793f67b85"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6312/magpie-cli-linux-arm64"
      sha256 "3ccb1a63e14f1a7e79d660e74dea98bde5439c277a35920c470a204faafef291"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6312/magpie-cli-linux-amd64"
      sha256 "ad00b25494c63a74e116fc4591a1316219df916850f088bcc4bc1855f8ad5ec3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
