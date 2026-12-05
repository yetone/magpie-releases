class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5736/magpie-cli-darwin-arm64"
      sha256 "2cdb66c9f7aaba822af1776de004d11b9c47dab30fbc628370bc715f516dafb1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5736/magpie-cli-darwin-amd64"
      sha256 "22383f79f7ce517c92771cfc84acaab2544c8f4d12b08ed6a24f8eafd1d5c0e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5736/magpie-cli-linux-arm64"
      sha256 "25990dd6977e23ffed9cbf2bf68744abfd441aac2ed5cb5b2491b5d7d4c63179"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5736/magpie-cli-linux-amd64"
      sha256 "5a8594f15ec370bce5dd3023f7987eec15321a60fc2a3d9dce848ff7b2255390"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
