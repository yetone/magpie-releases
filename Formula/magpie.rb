class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5126/magpie-cli-darwin-arm64"
      sha256 "06b77494860a2bc4355e1751c5eb9a5d238c9eb740ee7813321d03de66b81fb0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5126/magpie-cli-darwin-amd64"
      sha256 "e13a41b790fe6e4d5381ee7705acc62983f87adb349c859830b66802b0000af5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5126/magpie-cli-linux-arm64"
      sha256 "3b5c66ccf7fb73165dcccd79262b66d2e74aa05d349ef99839e5854177093088"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5126/magpie-cli-linux-amd64"
      sha256 "74a62d772f4fe84d56dd84a2faa642265928d36fc69fa03a5f323c9d4f88f12b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
