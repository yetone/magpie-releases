class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6887/magpie-cli-darwin-arm64"
      sha256 "57468e2667d0f0f89055273e8fab1d0430f75fe15eae63f6c520aec295166c0d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6887/magpie-cli-darwin-amd64"
      sha256 "2a7ad879f676af1d22574c184f5d79c0d33be1afb023a20462de51b675a98c34"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6887/magpie-cli-linux-arm64"
      sha256 "332b71048934d6549cb4c19c9a7d0c84ce7f1ecf1be9b8fc9663d7c99fa0cc3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6887/magpie-cli-linux-amd64"
      sha256 "cf62e64a0123952aaf6ab8cc25e3cb97daedc334f759ae23030460302f8ddab3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
