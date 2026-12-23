class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7287/magpie-cli-darwin-arm64"
      sha256 "1cd3e5b655c26519ecf3f1c432859dad9513a0c2da67e752f829c49a0b5bb04f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7287/magpie-cli-darwin-amd64"
      sha256 "8ac3b8c2b07b0eff441cfc824cfc65cdbcb440f7229e4938a2f72e5477134b0e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7287/magpie-cli-linux-arm64"
      sha256 "d97ca359f39efb46666dd6dd8e437a8868579642c292219ec2beb2dadcfb30e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7287/magpie-cli-linux-amd64"
      sha256 "376377dfe0c6d9cc9691133b01d604f3127e2026b09fced70767cd94ba11989f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
