class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7674/magpie-cli-darwin-arm64"
      sha256 "e32fbcc6270336f79f486c4f21c0d5fa247df64e5e74c8a253236dc705bfc840"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7674/magpie-cli-darwin-amd64"
      sha256 "0fdf1efccc8e110cd0fc0d53818221a32f92393e771f8aad08833fb828649a3b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7674/magpie-cli-linux-arm64"
      sha256 "6e4485d3f3549d84a38dd7825c37d7ad2a89fe38fb50f80f53c02546cbd48eb7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7674/magpie-cli-linux-amd64"
      sha256 "7d4c57e90bf503a44c3a43acfbb6bb477b84d99898b48fee3a75c39bab9449df"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
