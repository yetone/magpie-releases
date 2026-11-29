class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5099/magpie-cli-darwin-arm64"
      sha256 "9c251637093aef0fa8a3d3ead64e2e5d9c595c4aa230843f0c4184d496c1980e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5099/magpie-cli-darwin-amd64"
      sha256 "78bd1a8d5fd3b51864a217c2df4d54e3b0d24d80498ad99143c5314757b908a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5099/magpie-cli-linux-arm64"
      sha256 "799b42721ba7b86c6679eca25dcf764e82819a1d7f5e6261fd5d076e0220dfe6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5099/magpie-cli-linux-amd64"
      sha256 "956f4203ae9bc570b2b29e24196d4198ee9fc81d9aead625042700bf98473feb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
