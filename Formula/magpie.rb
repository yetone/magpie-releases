class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5186/magpie-cli-darwin-arm64"
      sha256 "86c9bd323307f004765f40ec59025d8899085ab2246071927fa680030e0b9848"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5186/magpie-cli-darwin-amd64"
      sha256 "89ed5793f25565b82f4a118a3283faca603d0f3036df0cf9729fa42a7e896371"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5186/magpie-cli-linux-arm64"
      sha256 "d1a64441894d85383df35bcf0e2559d2978ab5b682aa013d207a871a0c58fe72"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5186/magpie-cli-linux-amd64"
      sha256 "94d8bd13f49546ca89cd249ba7ffbfab3ff05145366600c1a3c3792149895e77"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
