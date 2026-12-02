class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5343/magpie-cli-darwin-arm64"
      sha256 "523310bb870c4425f89af6aea38d5e4c73ee7590557a7df2cb1ba5bcfc31e332"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5343/magpie-cli-darwin-amd64"
      sha256 "e38d4c553d2aa9443b3775ce1b0e49a0ebe1402a716e158dcccbb6b3cffadac8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5343/magpie-cli-linux-arm64"
      sha256 "6336e732572eca00560a6875516e173aa091137ee734a22a9d4acb89203c2602"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5343/magpie-cli-linux-amd64"
      sha256 "79be40dbf514ccdb7d219afcabc6d65141dbab6daa8cef417a3ed01a33c5f846"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
