class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6646/magpie-cli-darwin-arm64"
      sha256 "dc60f16c4e0a0b1701f39bc938c216958646c89b9cd4789b04bdaf03be46a53b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6646/magpie-cli-darwin-amd64"
      sha256 "1a1cce967a3fdc92185b3b540beebc3757b5ba6c757381c1f282aff06924d802"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6646/magpie-cli-linux-arm64"
      sha256 "f9e5eeabaee6bf91eaeb8aa99917e745444c2d58fc2fd34e39d9468697bf3fa5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6646/magpie-cli-linux-amd64"
      sha256 "d4a9b382a1f621316c33d36c834e27d71cad4a4e6b3fd00f2045aa4d4d7e0128"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
