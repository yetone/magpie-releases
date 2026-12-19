class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6738/magpie-cli-darwin-arm64"
      sha256 "3bea9804d4b0d170d397baa8e326bbe27dddfb8f64f30328999853e2cdb31add"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6738/magpie-cli-darwin-amd64"
      sha256 "d557cc5486a7b28ca512bb114f3ad5dbba77029d104f6ab59bd3f54014bf3070"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6738/magpie-cli-linux-arm64"
      sha256 "8472931d859aae250af4e1f7bd69a17a0ec96101f833b59baabbcc30a97993ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6738/magpie-cli-linux-amd64"
      sha256 "c3f6af222b49b4f767165082f20ffe28dc0dbeb607892b9c8cb51489a00c3582"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
