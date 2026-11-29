class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5089/magpie-cli-darwin-arm64"
      sha256 "d2b0f0e4f295fcaa2329d6017af361625e0d19fd5d307ec8030b22a54b2abe7c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5089/magpie-cli-darwin-amd64"
      sha256 "72827da2d662e10356843d515a05cd9fb805a8c5c3215b1356c38197496b5377"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5089/magpie-cli-linux-arm64"
      sha256 "c119585ca4f6ccabeba9c8f730d3136981d6e2144e5a1759d95e633d0f675f63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5089/magpie-cli-linux-amd64"
      sha256 "c3e6679b508ba83b926481742702d3206fce44b47a400466c0a6ceba2bed79e4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
