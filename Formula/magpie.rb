class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7572/magpie-cli-darwin-arm64"
      sha256 "4c086535e17fad13469146b98db5b574266d05bfe784e1c3c738a4d9835a0f56"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7572/magpie-cli-darwin-amd64"
      sha256 "4bfa7037468423cd83075e2f00f5e8ce89e35d4cb5307caf32197d645f070977"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7572/magpie-cli-linux-arm64"
      sha256 "c85b4e4307506c9289c7e23fec162ea669f8c7ded165dac88b880080f649681b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7572/magpie-cli-linux-amd64"
      sha256 "7cb1299a40ca9e11e650b4f8ff2cb15eca345a2c715da21d2894d356960b6a5d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
