class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8030/magpie-cli-darwin-arm64"
      sha256 "1b180f531044f69e2f6521cabe88b5c937cb06869cc54097f27aa2ce7a789cc6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8030/magpie-cli-darwin-amd64"
      sha256 "3ea35da4babcd2b9547bafc59ec9cc75a2e8a0825210cbc7ab0124e760a378f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8030/magpie-cli-linux-arm64"
      sha256 "3c0585750a7fc5bb518afa29187cf227120502dcd5f5bf19c62b3094b52f8713"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8030/magpie-cli-linux-amd64"
      sha256 "35ae443679dc3b649652810238b1b0cc5d3545d37a9475dd9b95e7600062a4dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
