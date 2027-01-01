class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8224/magpie-cli-darwin-arm64"
      sha256 "cb10ecd4cb4b7ddfb31d63143f9f546089a45bb5346e2d98ef75d9f6f8da90da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8224/magpie-cli-darwin-amd64"
      sha256 "964a86a800573c3ae76227469204b33f9381987dda83025fc91cbc077fe1f28a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8224/magpie-cli-linux-arm64"
      sha256 "b3c68f3b1b65ab8a74be3198efbef3d738325f4c79d98ccfb1079a29e5eec06f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8224/magpie-cli-linux-amd64"
      sha256 "ae62580c6be5b08124c64c335cabfdba850038c520ecf2cfe9b1f0735804fbb3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
