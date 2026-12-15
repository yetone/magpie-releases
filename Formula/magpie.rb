class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6492/magpie-cli-darwin-arm64"
      sha256 "7d9c037dae61bb7384efc296c24055464797759c889eeec4558698915b3763b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6492/magpie-cli-darwin-amd64"
      sha256 "d6e9a5cc41dbf4db45261cb7d417253edcc3e89fe684b812d261716a2e66c3a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6492/magpie-cli-linux-arm64"
      sha256 "6dedbc78f09151413070e67a946537c5153f5c4d2d9d80918aae9c6a64dd0dc9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6492/magpie-cli-linux-amd64"
      sha256 "d18a233728ced506838d6b35cbea49793f6c4e0dd3f76db04ff0e0e95ec1380d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
