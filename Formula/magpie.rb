class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7264/magpie-cli-darwin-arm64"
      sha256 "b62cc4fae62b7b832356f0cf6d91a529d01218983b1f422f088526156c9d3cd1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7264/magpie-cli-darwin-amd64"
      sha256 "03ab007d88be20e31a7103da7ffd8de82f97a039e0847fe0f1ac8dca408759c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7264/magpie-cli-linux-arm64"
      sha256 "522a86dd1697dd99e50c1a0f6690936c6a363576ec7b7b1768aa7223170592d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7264/magpie-cli-linux-amd64"
      sha256 "fe34e45d53886941cec4c27f15bf41f3fea6760ea0bbfedd07c40f76f7f6388f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
