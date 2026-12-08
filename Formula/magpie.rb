class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5951/magpie-cli-darwin-arm64"
      sha256 "2a6d76c41aaff2e7153c6b8e83d021f51c4f8d2d623b3e463cc2f7c56993ad18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5951/magpie-cli-darwin-amd64"
      sha256 "bb8f70fc65a0247f738bba93800fc038e90ee78d46e770e2ea843b4e89857720"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5951/magpie-cli-linux-arm64"
      sha256 "850b47c54e0ce641c6b422f17c0d599717c8a3097070ceb91eedbf84fbf0167b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5951/magpie-cli-linux-amd64"
      sha256 "3561e40a81e9a648a9192a5214c52525f25f85228b1c1aee35671125112c2a0e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
