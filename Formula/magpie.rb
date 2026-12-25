class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7621/magpie-cli-darwin-arm64"
      sha256 "639ebab3b5ad4844d9bd4113b95ceb5f3f8401458d2171d2b28706310f328829"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7621/magpie-cli-darwin-amd64"
      sha256 "f7d241fc131f351b5dec3c15949fef2b11096e2ff4e94726d41a5eaea8fbebed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7621/magpie-cli-linux-arm64"
      sha256 "3aa55d8f5407fb390315faa3ad6077213af99be5c5537ed6f496471d30af25ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7621/magpie-cli-linux-amd64"
      sha256 "65cf3c5654563354cd360e72e1e053f04f0e0551e081dc181c7a4bca56450fb5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
