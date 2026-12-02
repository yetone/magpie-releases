class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5418/magpie-cli-darwin-arm64"
      sha256 "8e5ac52d83e8ede21749fbd2fda81e78a1620eca2e68da89b9e93f940b668ea6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5418/magpie-cli-darwin-amd64"
      sha256 "f041495621d2fe159d92847c511943b9df5d26e93a8a19f949681514ec5cfb6f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5418/magpie-cli-linux-arm64"
      sha256 "d02bff6b9d21f1c0b5534e2d5955359eb6b9bdc69b7f534ed3cf76c6cca12ca1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5418/magpie-cli-linux-amd64"
      sha256 "7e8fd09d6f3f90e0bc6c109bcead2d4134bd96c22a6577acf3986eb1ea0e452a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
