class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5446/magpie-cli-darwin-arm64"
      sha256 "d12112ccaf16d78d1199fa42fceb2c907ed740fd2375a990a295d5658bb84c5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5446/magpie-cli-darwin-amd64"
      sha256 "97ddb8ac7bd3daa0f727511b448a72f72974a97c85b3254b020f1682eae1d2cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5446/magpie-cli-linux-arm64"
      sha256 "485be42cf6724e64f66b35f5bb431ccd80f7f0c5ed30bcf024bb418c107b3376"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5446/magpie-cli-linux-amd64"
      sha256 "f3535dcc432ca249547289fad12c8a5e894ebd22d985718e30b77c2b634d3d94"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
