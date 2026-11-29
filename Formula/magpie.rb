class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5108/magpie-cli-darwin-arm64"
      sha256 "34a422cac609994a87e2a6391b6c264970160963bad6e2595810ee17e264dbca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5108/magpie-cli-darwin-amd64"
      sha256 "71cc0a701428197d5c4b8bd574d9869ae3948dd29b0d48d88d1afe39d6229d96"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5108/magpie-cli-linux-arm64"
      sha256 "e002aab2087c252fedf1317dc1436028988b5e9bbcfdaa13e2566cd09ca9b0af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5108/magpie-cli-linux-amd64"
      sha256 "a63e91a66a56c9bb1954ca8916d33f4c3f50057cf9eb0b89d4ff774b43c3aec2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
