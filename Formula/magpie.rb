class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6323/magpie-cli-darwin-arm64"
      sha256 "9f817febc5b4fb53530c9f208be21fd3f029beb0ad14e5145458c9cd75c2bf40"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6323/magpie-cli-darwin-amd64"
      sha256 "c54b0d2514ec4e9df7f4b9426a4b1619242f95ede90915c4fa88f603c4a8050a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6323/magpie-cli-linux-arm64"
      sha256 "983a9d975b645b07478e3f51efcbe52a311f3cffc409ca36a049b99c8dc392fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6323/magpie-cli-linux-amd64"
      sha256 "1488b716383a0e1a41ef52b08bb2f0777825f8dfab9828352e52ba497891249b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
