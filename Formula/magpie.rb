class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6637/magpie-cli-darwin-arm64"
      sha256 "822b06b5d7543109684cfce358f2e1c3c70074cd520739bf92f891a1cade6514"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6637/magpie-cli-darwin-amd64"
      sha256 "33afa994b752cf3e34f8ada5532ff87c810b21fbc5858d15373a999a8b69dc93"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6637/magpie-cli-linux-arm64"
      sha256 "24117ebe9105e3c44afc518a89dd3d7476f3896d5da6e0b160cb3cf42289f235"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6637/magpie-cli-linux-amd64"
      sha256 "19677bef10049fc7c21947757d4335d6451ff8ec2fd60e4aa186b0c5845489da"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
