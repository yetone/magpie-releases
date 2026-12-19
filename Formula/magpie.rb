class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6784/magpie-cli-darwin-arm64"
      sha256 "1c9f92e741ce09b4e22c09acdfd01f88418b7038224fa051fdfe939b0a99c280"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6784/magpie-cli-darwin-amd64"
      sha256 "ac77a01fd93ff9525e9fa17ba24be6b8e5f8bcb92fc686b58fe43490058757a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6784/magpie-cli-linux-arm64"
      sha256 "b285a59236f910ce001c622d7f9576b12760f0cc1bbde2a21f1a0317c24b0703"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6784/magpie-cli-linux-amd64"
      sha256 "784684be3f830f564567f86ef49837fd5cbd346fba6bac156e58663dd7a9839b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
