class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7651/magpie-cli-darwin-arm64"
      sha256 "caf1b1abcaab688b1227c485756cd8511ba48c36d9dd55fe83387396cd231de1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7651/magpie-cli-darwin-amd64"
      sha256 "c3f0faf101891459efdcdf46a6e86ff60ef0e16e043ce8d446a9effc615645f2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7651/magpie-cli-linux-arm64"
      sha256 "0e961e37678894bb0feb61670778d81e2455f9ed3e6814473803824efba89722"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7651/magpie-cli-linux-amd64"
      sha256 "e73f3c41e7be2e5ffe13a37d2ffeeb2127290035752fb072b14cdb9b16d020ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
