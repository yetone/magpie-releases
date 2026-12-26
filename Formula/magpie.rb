class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7714/magpie-cli-darwin-arm64"
      sha256 "f6f9773937d72a3c4ac685829c86e9a22b99356b8889dfd6a507418cf572e234"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7714/magpie-cli-darwin-amd64"
      sha256 "fca0ac0917df2ea78e07ba27c236e5c7f5f0a9a594dab21c89e24e9293428d82"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7714/magpie-cli-linux-arm64"
      sha256 "75aaa047864368cd47a2fe8c8fed8e55efd176d0bdae63ef47742e18d7352b83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7714/magpie-cli-linux-amd64"
      sha256 "c625fa3d09d725a889a1e41fc4c42b4691ff1bcb3552a71a75f4bb1a095a08df"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
