class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5717/magpie-cli-darwin-arm64"
      sha256 "ca0b3c7ca5c9b075bb1e454730673325d9a40ecee817ac0491a820e9ec80c8c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5717/magpie-cli-darwin-amd64"
      sha256 "0eeba3f1c52d615e2d293f93c239032d6167d2cf93c90d3caef9a5fd32155460"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5717/magpie-cli-linux-arm64"
      sha256 "368529b5584c8b3ac1ee29e2a984022098cc83317f7c2d27c94d7a3d2cdea225"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5717/magpie-cli-linux-amd64"
      sha256 "f1a840272193a0ceebaafec675cb1104d6116d7c367b0f9c6df9fb8048e64a77"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
