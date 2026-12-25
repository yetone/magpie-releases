class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7704/magpie-cli-darwin-arm64"
      sha256 "2c416022afa06ce996a75b519ee2b7af4e583f379ebdadb776f368d5d99ae296"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7704/magpie-cli-darwin-amd64"
      sha256 "69a4cc4396a2c3da78a5978055b9831de76023f0c75712155f93ee81404dd21d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7704/magpie-cli-linux-arm64"
      sha256 "ff8cd349fac57d3cccc48d80e3aed3b12ff80e25f593c01fbaa0fd71e733c5c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7704/magpie-cli-linux-amd64"
      sha256 "ef81fed4b1e2649862bac01454c906af14237f570dc3b208f7731355d3f98a1e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
