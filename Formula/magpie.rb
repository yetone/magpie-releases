class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7034/magpie-cli-darwin-arm64"
      sha256 "7d37cc311e01c3aea145b13678c9f4e8df2a1ae7a8a1868c9ed7d5ec6bedf5d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7034/magpie-cli-darwin-amd64"
      sha256 "b517ae2660f1dc889debe3220079af67cddbe543e873cdfc8f61f8ad0cf90ec4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7034/magpie-cli-linux-arm64"
      sha256 "5736d739c242730c3bdb8d109321359e8d3afd57a93fa1d6f63256eb71859a8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7034/magpie-cli-linux-amd64"
      sha256 "90eb23b07d4e86fc37dfa98e8a02349938808ecb7813d076c1a520664c5323ef"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
