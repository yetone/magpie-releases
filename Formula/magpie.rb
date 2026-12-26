class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7735/magpie-cli-darwin-arm64"
      sha256 "7686e50031396400396210116fd393845af160b5ac70eb7a93d9b6a3e3206ff1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7735/magpie-cli-darwin-amd64"
      sha256 "c86f9edfbc64e430f7561edc80a6dcde50357f5ec29fc412d2a2eb3b5eab3b08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7735/magpie-cli-linux-arm64"
      sha256 "89d322a2ecb2a7bc1bd9d0635f844d785459159957704529fd5601c04abbae80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7735/magpie-cli-linux-amd64"
      sha256 "ffbc8e3281f9a86680e41590c7bd2952331e3157ced985d23e1ee2bf0ade286c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
