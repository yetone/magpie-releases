class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5210/magpie-cli-darwin-arm64"
      sha256 "3c9810062d55e81b662a1cfe0b5378b5db11c60aaee309bb230c7acccf815d4b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5210/magpie-cli-darwin-amd64"
      sha256 "7b33c6303e6800f9cb3ee0b5436df9f94ed68365437c0aec82e1a9ad1f4c3a48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5210/magpie-cli-linux-arm64"
      sha256 "07d28fea681cd2dd3d8a4cc25edf69d4ac4be7668989e6d57b800568a0351b48"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5210/magpie-cli-linux-amd64"
      sha256 "6ba7001b16c024abc6b2e5ad2b42e6f2c35407f9b3defcd7c82233f8fd191f41"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
