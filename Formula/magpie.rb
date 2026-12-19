class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6786/magpie-cli-darwin-arm64"
      sha256 "7bab5e765152df7a2ee82d277a9bc514d09120a1c53da9f76cf0a9ebcf0207f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6786/magpie-cli-darwin-amd64"
      sha256 "54f397d2aa5f05baa680420183631623df0855bfc0ecb5e4e2004e3d1d0c5250"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6786/magpie-cli-linux-arm64"
      sha256 "0462655ae6d4bb650522c73690dd2dbb53dc39e4261adbb074b8d035ed78e0e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6786/magpie-cli-linux-amd64"
      sha256 "5934d2c4b2cfdac0ef0c5814af621f42d4fe8493169a92b88354284bb88288d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
