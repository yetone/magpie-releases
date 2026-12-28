class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7914/magpie-cli-darwin-arm64"
      sha256 "148e7e895779b4283d4e2ebb1f4b7d89aa475533ce9d5f3b916cd78601bb3f26"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7914/magpie-cli-darwin-amd64"
      sha256 "6d08877ae6b98347fbe01baee533cac0e91d2518a6ea09bed1cfc32b929d8a0f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7914/magpie-cli-linux-arm64"
      sha256 "b3ef0fc6c188e29ce6739432e36e57f0f395f9bfc0f71b9befe64adeaad88266"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7914/magpie-cli-linux-amd64"
      sha256 "d00cf5904922feeff4c278b77aa3eaecb6359b95c6f17504bd3624acf3d56116"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
