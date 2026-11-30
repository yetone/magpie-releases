class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5198/magpie-cli-darwin-arm64"
      sha256 "a119212186e3c55e10efa9675051629ac4c85ea783a7f1dd0332f811f7a1a8ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5198/magpie-cli-darwin-amd64"
      sha256 "d86a53db2c01d2e19b3d34cd97cb3ad74a3f2cc4c974230da451569cae11f121"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5198/magpie-cli-linux-arm64"
      sha256 "6d73c741fda1865dacac992a7489de77031f81e0cb1ed80faa6004f26fc3b373"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5198/magpie-cli-linux-amd64"
      sha256 "aba24091b118a95db22de0114359bf8253a8ff6f6aa867e0d72be2b2309eed79"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
