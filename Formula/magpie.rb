class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6930/magpie-cli-darwin-arm64"
      sha256 "2d9c7299ceadf61bc5857a8cd5c478d6ccabbe71f75137930a2fb8fafbf7a11d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6930/magpie-cli-darwin-amd64"
      sha256 "68431d72b3d568eaa61a321aaa9783f932d746f10ca75a81651973bc26defc15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6930/magpie-cli-linux-arm64"
      sha256 "fba09b9c1998403e7719496fce02b9a24552e7caedb81cc7fbf511cc1e9622db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6930/magpie-cli-linux-amd64"
      sha256 "4a7a16d3c8b3e828c5fafadc5a6323eafe33c0eb7c280f9bc0f917ed558c0543"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
