class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8092/magpie-cli-darwin-arm64"
      sha256 "a1498f594158056ddcf2dd87c56eec0b04b34edc1c0b4f6ee217d81e548dd70d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8092/magpie-cli-darwin-amd64"
      sha256 "5968532c9b5a1cfe426b6f7683e5ca28d2e4016f15f7c0b9796f7a4660a0d39f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8092/magpie-cli-linux-arm64"
      sha256 "b8fa62cacf0428865d2b0954f1add27df804464b938765c8c614f356273ed24a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8092/magpie-cli-linux-amd64"
      sha256 "a5d932d37968017a5b1adcf3a055e2b1ad9b93276f5ce946a0014b6863237ca8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
