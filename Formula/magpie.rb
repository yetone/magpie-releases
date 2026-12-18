class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6705/magpie-cli-darwin-arm64"
      sha256 "fe2cd9531f7a32a4907e4b3831c328854dda802e53af736a06525928741fc3f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6705/magpie-cli-darwin-amd64"
      sha256 "2031baec3ea68cf21efee2c1923030094ffa68099e63bf8faa1415c23526b7da"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6705/magpie-cli-linux-arm64"
      sha256 "580c3dd70bd1d73ed44523fd367b02b2b34a0f442a984e01189fe9dd07a553eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6705/magpie-cli-linux-amd64"
      sha256 "9cd294df5ca003e088c56757ed44af35debd3c3ebacbc3bb4c2b0f33d3d6a3ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
