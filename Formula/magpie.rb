class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7288/magpie-cli-darwin-arm64"
      sha256 "bf74405597aa23fe82944b86dd04ffd4a2a5a6bffab82f55e2cca75210b42b38"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7288/magpie-cli-darwin-amd64"
      sha256 "37a20e0f92b7f7122f8d1ea3e1366e38f66ce35e189cf1b501ebba6ac8813369"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7288/magpie-cli-linux-arm64"
      sha256 "57d8e16b9c0e3e6802e50e6f777c83d6bd1cc32fe14f88374e445395333f008d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7288/magpie-cli-linux-amd64"
      sha256 "e04a21c6947ad6688b52e527546e4f0b14c4eb0bca1955436b8b5d4c461ec96a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
