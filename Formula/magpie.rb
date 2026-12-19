class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6792/magpie-cli-darwin-arm64"
      sha256 "6c539e3980b7aeb0b168a66614bf5f9da94f7f40734a76d3c8a34145869d5e4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6792/magpie-cli-darwin-amd64"
      sha256 "a6d810a0c49d54c3482d3797a1e084bc5cf9be63012e10b541795e3d3367f5c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6792/magpie-cli-linux-arm64"
      sha256 "29269ed9e2db7c4b6b31e7c2f347c99ac66f486e25aafd88204652d1f3887507"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6792/magpie-cli-linux-amd64"
      sha256 "339a1f570dd587ed15d942991ac0f8383a938b0c46f7e61c8d5d9a902fd682c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
