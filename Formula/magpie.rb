class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5712/magpie-cli-darwin-arm64"
      sha256 "46d2d8a5d7909610018883ff5e5c9e4a15bd2e1f3379ed41d14c1338d07659d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5712/magpie-cli-darwin-amd64"
      sha256 "8c4aafdd5eaf5ffbefce9ea3a7f07f17f4b39faedc00079abeac56f5739a5d47"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5712/magpie-cli-linux-arm64"
      sha256 "291d7af87c82d9977985fbf2db0dd9c9d804504463ae076e728400cac1d82ac7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5712/magpie-cli-linux-amd64"
      sha256 "b87906c6fafc27df828de9a3d6e64733c540ea3759c4c15545ffb6dcd5769482"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
