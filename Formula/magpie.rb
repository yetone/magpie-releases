class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6815/magpie-cli-darwin-arm64"
      sha256 "8b9a6d11c462fbbc43e66336a118c0955d25b7fcd51a5d52b1b8d132c4ef54da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6815/magpie-cli-darwin-amd64"
      sha256 "9ea41b4f673782951f6d0789791e3860bd927dfa98a93e34ae4f640eb5235924"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6815/magpie-cli-linux-arm64"
      sha256 "5d6ff0c665c94b863b185e9d129f6b1062e02bfdd081393e955e346681da0b6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6815/magpie-cli-linux-amd64"
      sha256 "0b4f6289e264e59634f2c09d648fed907d41e931a79e82085d41bebfaec7862f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
