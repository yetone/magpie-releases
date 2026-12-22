class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7066/magpie-cli-darwin-arm64"
      sha256 "39ab1dd86987c689ebf5a03e7ceb03a47340a5283665f728941ceea30a5887df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7066/magpie-cli-darwin-amd64"
      sha256 "008c24b077848b0e427202f1defe25be24b7f4d6c5262f26e8d3a3aad346ede8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7066/magpie-cli-linux-arm64"
      sha256 "2e61fb09cf69ba6b3182cb3b65cd864d14ed0983907cb611ce7bc34d65027f82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7066/magpie-cli-linux-amd64"
      sha256 "3f0aecd75f1843355cdda1e1c5a8e643823fe192b5b3f1b12faa909ab3baa2f7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
