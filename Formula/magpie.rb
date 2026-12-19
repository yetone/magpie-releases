class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6747/magpie-cli-darwin-arm64"
      sha256 "4081002471a8fa0e31c01edc34a5216758d4d711c48f8f52e256cd2af52b11e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6747/magpie-cli-darwin-amd64"
      sha256 "68d6b004804de87e1db5625319c213695d5ed187548a10bc1978cbab2c6b5974"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6747/magpie-cli-linux-arm64"
      sha256 "7f4b1109927769ef1d65dbe210cf071fb003070b2d244a6b8bb6dc429fc9c735"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6747/magpie-cli-linux-amd64"
      sha256 "b9a7ef5659efd7c4f0cc7e95a8247d52aee735365aa38b205f731f9cbe056cfa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
