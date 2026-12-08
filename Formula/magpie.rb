class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5918/magpie-cli-darwin-arm64"
      sha256 "a92fd84b8fffc7acdc3bff2eae430a70ed0ed90f58a6fde4e0203641997554eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5918/magpie-cli-darwin-amd64"
      sha256 "2ab00d349b730ca276eba0247d9b82a73aee9c8c7d25daab18f424da4262bb6e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5918/magpie-cli-linux-arm64"
      sha256 "e03b5dc9552e0a58585fbbc6ec85536459e5337e2e229926ae7825534aac6def"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5918/magpie-cli-linux-amd64"
      sha256 "17bfc2a22fedb8f0aece5077c09f0fabaa34b75c804e8fa26f021073c1f3fc83"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
