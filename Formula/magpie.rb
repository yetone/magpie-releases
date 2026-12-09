class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5991/magpie-cli-darwin-arm64"
      sha256 "032cb3fe20d121c0cc387370e274b0851612625596350c883437655429e116e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5991/magpie-cli-darwin-amd64"
      sha256 "f75c8b5aade6320df56042e72c94a1238ab5c6d1c5115dd058fd2eef11fdeaa4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5991/magpie-cli-linux-arm64"
      sha256 "6014f98b9dd1745194fe0063caebea9f9450d82f20d53a0163cee5ea7b84adf6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5991/magpie-cli-linux-amd64"
      sha256 "32a105c1fdeda2e1d60d112fbbda541413679008914d84c363f0a51ce0ae225d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
