class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6536/magpie-cli-darwin-arm64"
      sha256 "6325b3a8ee0d9fea053723fbb4f779755fb2fa17f76fe0c1f5ca09dfdd8cd333"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6536/magpie-cli-darwin-amd64"
      sha256 "d46dc9bf72783bcba92721474fc79ea728f00083c67a7e331344fe73c8033876"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6536/magpie-cli-linux-arm64"
      sha256 "c54875e5c67de2762bfb391a88be595a3e249b05ba040bed16aa549d814e66c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6536/magpie-cli-linux-amd64"
      sha256 "3d15e9a43925887d2e7a2116481dd224e57dcd00c09886c8ba7845d1bcc2e580"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
