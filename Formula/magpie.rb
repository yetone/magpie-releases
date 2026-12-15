class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6493/magpie-cli-darwin-arm64"
      sha256 "dfd12382da3f545c5dc0f9ba7a0b37b526aa4621800298c8b516d5c632d34ce5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6493/magpie-cli-darwin-amd64"
      sha256 "8721990dafc60cebe6706d722db523b82812a606d48240639e478d05d1868969"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6493/magpie-cli-linux-arm64"
      sha256 "9d2773e0ac1923f8386d06b8db08c27990f1f0a44743890109683d9c5273bd90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6493/magpie-cli-linux-amd64"
      sha256 "d2f2041b2154abcd082e648ef5e251043203e129461a40d19f368f96fd36419f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
