class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6244/magpie-cli-darwin-arm64"
      sha256 "b2715fe6f646a0392f3f07e79930a5129182a152f0b841444fedb06d8cc737cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6244/magpie-cli-darwin-amd64"
      sha256 "f0330e09a53efa6f99e0581eeb1dabd17d17568ccaabe7be12cfd7dbe8f5a9b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6244/magpie-cli-linux-arm64"
      sha256 "1fa7015982fcc9d1d25aeecbead391e4c27f574b0757aa92857fae7041cb18bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6244/magpie-cli-linux-amd64"
      sha256 "f122c88661f6bbdc4c07d943c4cae0adffa77e2d8e87cb0583fea7a8743c1cdb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
