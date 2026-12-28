class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7924/magpie-cli-darwin-arm64"
      sha256 "2e39a4e41bcb5e75ba76300b69df6badac816da970d79e78b73f329469af8d79"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7924/magpie-cli-darwin-amd64"
      sha256 "6daf54df5ef272340d697cad489cf56f104fede5c7b8e77965f2621e890cdccb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7924/magpie-cli-linux-arm64"
      sha256 "dd7121c50927a4ed23e06137a1aac2dd11b91bedbbd0e706cdc43d9fb07f9317"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7924/magpie-cli-linux-amd64"
      sha256 "69c85c945b980979e3372d57f9754c842d2ae0af603bc1a92271eebdcfd321d4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
