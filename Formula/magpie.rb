class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5843/magpie-cli-darwin-arm64"
      sha256 "98284c419f5b264fd5778ca317c8d40c94df614bb06889ed4b134fed575105a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5843/magpie-cli-darwin-amd64"
      sha256 "54c6f0b17b59acb67b09c23e994c731cb551d8686cab9d9f201f923bb8cfdda6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5843/magpie-cli-linux-arm64"
      sha256 "6233318141b65080e62fc708f164af60f87629b29d4c2d437e11adf80d85a4a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5843/magpie-cli-linux-amd64"
      sha256 "b415a1d46ee8bda04b0fa92d3902fc65f6c4addf6e9e3c62122e3c3a3b960045"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
