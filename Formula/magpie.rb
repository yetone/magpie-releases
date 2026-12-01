class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5270/magpie-cli-darwin-arm64"
      sha256 "f011a110373f7d3691d24d37921724929a51ce52b80c21dabae6996a8309cf0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5270/magpie-cli-darwin-amd64"
      sha256 "6670c022c035b5d100c64fdae138aa2b7c9fa1f9ed7debb069214faa51220b0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5270/magpie-cli-linux-arm64"
      sha256 "b0cd759f98fb77b2943969700d3413c748edadf088276409abdea175ae1f41c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5270/magpie-cli-linux-amd64"
      sha256 "c21c8dd84ca1862cc6ac26f359490c2ceaaead04bf1fa8b304985c50fc351a97"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
