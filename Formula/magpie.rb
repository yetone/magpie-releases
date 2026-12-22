class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7058/magpie-cli-darwin-arm64"
      sha256 "6a06d909eb56c4ad74761e4af24108d21bb00ff4133da42b170cc25ee63cd389"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7058/magpie-cli-darwin-amd64"
      sha256 "529321b969a7aaf6d4d1f3c02c4b78c0c774cfa8f44283a6cb889e54539a1c9a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7058/magpie-cli-linux-arm64"
      sha256 "ab857f3a640bb6381fb23403f4fd2a48dc098ce7214a3d17f9e1765a66dfc583"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7058/magpie-cli-linux-amd64"
      sha256 "cc093b7a6d52db5c8f3c2f4c260a49b4e0c318c47fe7cd977b5fea024661f066"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
