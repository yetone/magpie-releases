class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5756/magpie-cli-darwin-arm64"
      sha256 "4f571653fd7e37baa79c58566cff720d1dd5e77da9fb6f0436a3d5b0b85e2ac2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5756/magpie-cli-darwin-amd64"
      sha256 "b6db393438eb34d4b047abfe32311c5135368a537298311d6e33c0710516585f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5756/magpie-cli-linux-arm64"
      sha256 "e676d4cddc342fbf4a4deb75ab3cb7b1e5d076cf776744f91a17aab5e3c3a6a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5756/magpie-cli-linux-amd64"
      sha256 "5bc6e33f10e30d648cabf94cbb3ca87fa54b39a939d3c26e327f0e93eafcef44"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
