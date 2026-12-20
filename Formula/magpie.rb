class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6955/magpie-cli-darwin-arm64"
      sha256 "adb99beb4124540d891023a62f2332c7151f852714886d65932655e5d8bede22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6955/magpie-cli-darwin-amd64"
      sha256 "41f43f3d8cde122a072969eefc2493415674a59600a01b7fc7bbd8af801fc8c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6955/magpie-cli-linux-arm64"
      sha256 "6da9a5b3298c6dae121607359f531404bcdcf7c6cbd9df0fc40d30bb6748edf6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6955/magpie-cli-linux-amd64"
      sha256 "f67422441e8e2b855f535105d7a24914acd5e35f467db28efedd9d5b27940864"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
