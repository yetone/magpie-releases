class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5839/magpie-cli-darwin-arm64"
      sha256 "8e484f72d2395bc039616b2119f65cfb312b171b5d051f5494b3a6d62688e2f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5839/magpie-cli-darwin-amd64"
      sha256 "2842d0d79ca3ca4fe2cc2188a36894904e0d3f77cf0461c971c39abfd98720a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5839/magpie-cli-linux-arm64"
      sha256 "41c927e91882857e12bb91e226520b1b4a2741e8d18097598e36c6d6cda154ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5839/magpie-cli-linux-amd64"
      sha256 "67964da216d983e077ac82673be39c21174cba42f21860520b132646cbd4c844"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
