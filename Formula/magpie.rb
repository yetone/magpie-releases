class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5876/magpie-cli-darwin-arm64"
      sha256 "e94203d179c159bbc298ec42e7cd1818cd4c7174d3f0084263901b527af68bab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5876/magpie-cli-darwin-amd64"
      sha256 "9ecbe801e3ac2448c9699122e95cedbb27f9de9ae6d509e6c2082326dc5c6be4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5876/magpie-cli-linux-arm64"
      sha256 "2f2007eb63b22593374fb58404268b3cdb1aec1d7e35db8867c736e0fbd907ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5876/magpie-cli-linux-amd64"
      sha256 "e9c3e9ac31ed0cad9934d614e148fee8d5331a6733a52701f43817394ca51709"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
