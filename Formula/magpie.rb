class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6677/magpie-cli-darwin-arm64"
      sha256 "3078343ca76b0062b229febbb56af5702eefebfefeb9bafb1677fba8e1034638"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6677/magpie-cli-darwin-amd64"
      sha256 "2f2b887880f68999b2c24931de6bd9d84dd1b2867e9034542d29afeb5ecc0ec5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6677/magpie-cli-linux-arm64"
      sha256 "e96588c47ff29a14de9a57407417957ff2116cc007a4675dc4e950adbf157837"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6677/magpie-cli-linux-amd64"
      sha256 "ff7963f28279937591621373783b58aaa50e912db1a83ba6f7cdf19918db6650"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
