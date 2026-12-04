class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5647/magpie-cli-darwin-arm64"
      sha256 "8e086dbf46d79fc7ce7a4e228a5e7720f8d200c11e6dae03f8bad129fc6ece7a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5647/magpie-cli-darwin-amd64"
      sha256 "ba0aee907ca8389e7104a59b3376b665ff80df214ebe43b24de00c0aa6a0bf30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5647/magpie-cli-linux-arm64"
      sha256 "650be6e9c0080a1e436b4b1eb6b272bee0f361e53e6b1072204089acb8662b7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5647/magpie-cli-linux-amd64"
      sha256 "b760d5199634f7092f2acf0996c0d96e36d195645be3c238a8743e24af2ec842"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
