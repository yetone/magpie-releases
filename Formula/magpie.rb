class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6816/magpie-cli-darwin-arm64"
      sha256 "2768f6ece20b6a86869bbef912d4617140f83d0490a03e7014572104f0565e49"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6816/magpie-cli-darwin-amd64"
      sha256 "cc9b65789a0f4343fa7375308971878d21571f54171d8833b9ecfcbc12a5ed36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6816/magpie-cli-linux-arm64"
      sha256 "81ac16bfbe66c525f14201b428684aaa55c047005b1f724d2cbe9645d8aaa395"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6816/magpie-cli-linux-amd64"
      sha256 "a83f0cc57b3a7ca6c2aa6af50fd9d9b34824de4331bfaa6c6feab2daac3d3e03"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
