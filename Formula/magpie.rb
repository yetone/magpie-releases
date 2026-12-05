class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5726/magpie-cli-darwin-arm64"
      sha256 "1385bee71f23dbede627a9bb571a9d80f89421ec3a3380094e79d1f4dbf3705b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5726/magpie-cli-darwin-amd64"
      sha256 "40c590a3b6868e317eaa0f0182120ebb94805f27a29096ac2f00eaef13008c61"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5726/magpie-cli-linux-arm64"
      sha256 "a2499e3daf8b435329fdc2f6a20f16d96fa954217252dca12b968b56879f69fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5726/magpie-cli-linux-amd64"
      sha256 "d811a09a765f936b330d8eb684a1c9431677a1b676bfcb78736d7f942a13d973"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
