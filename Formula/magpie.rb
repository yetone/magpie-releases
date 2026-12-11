class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6179/magpie-cli-darwin-arm64"
      sha256 "b43337b448d4db59fe4c92825ca332251f5c86857dc773a05baff95c137a7533"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6179/magpie-cli-darwin-amd64"
      sha256 "52304b52cfc1506f1e873682cf2de5e804db82a78849e800d791114c2862eefe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6179/magpie-cli-linux-arm64"
      sha256 "ebdbd41c47d91a291a570f1f7b48f26aa0d4f6e573490d40c9534f49e101873c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6179/magpie-cli-linux-amd64"
      sha256 "da4d3928551be4c55f4c27ba5cd3fc3f6ed90ddf1b2dfb4e793b6e1a1c3493b4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
