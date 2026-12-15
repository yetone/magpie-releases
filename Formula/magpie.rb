class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6553/magpie-cli-darwin-arm64"
      sha256 "fc8960c8728c1c346615baf81b899496061952d3b6792c01182570dbe0c6f272"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6553/magpie-cli-darwin-amd64"
      sha256 "d82c5a36c71e290df9c428c6cdfbd5b831604018024a2d384b6e29d3cb9e9bb8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6553/magpie-cli-linux-arm64"
      sha256 "b75d7ae01355f8c453f1fa80bd08ce78ac8ddd5051f2d2c900a952e74403f8b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6553/magpie-cli-linux-amd64"
      sha256 "99207293532e102ba7ae9f655d617403dd80552e12bbfce8b25ce7855241c0db"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
