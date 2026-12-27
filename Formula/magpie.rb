class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7820/magpie-cli-darwin-arm64"
      sha256 "dbf32cc507a649c162ea3e0c20c9bf8fc0fb089e783029641f488e1be844b950"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7820/magpie-cli-darwin-amd64"
      sha256 "385264e9827175048cd5690cd999e3cb7ace3f6be044a025cffb3b764a3f84e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7820/magpie-cli-linux-arm64"
      sha256 "1980d6bdcda2aa691fd033dbac97b29f64adb5070e47801a92c092e13974c9c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7820/magpie-cli-linux-amd64"
      sha256 "0f300e9e582764904e770951fde40bb38d7e9280aec07d2a78353857bf236e87"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
