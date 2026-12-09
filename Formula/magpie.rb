class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5986/magpie-cli-darwin-arm64"
      sha256 "abdd51d6f79426344b67085e408cf9010fe62151e008c253b93d69539b8e758b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5986/magpie-cli-darwin-amd64"
      sha256 "acd0fa580b91e3d8827f11095a5469b0d8f0a73327ed1fb81df75288eecb0a8b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5986/magpie-cli-linux-arm64"
      sha256 "2e7f40c2a1b1ba3d97c4830e953532f716005eae547997285dc5c0b0fc01704b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5986/magpie-cli-linux-amd64"
      sha256 "29abfdb2125da2deca4a9411ecfa71696df2791a8e725388dcb0a7c3e987c57a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
