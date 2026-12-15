class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6522/magpie-cli-darwin-arm64"
      sha256 "08b778725836bb0c6576b9071306cc325e38935e8b82ff9c1941a92fa6f76c84"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6522/magpie-cli-darwin-amd64"
      sha256 "a7b379324b6e13bbf4910615480842c26ee88d8e2168e5d7e280724c700947ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6522/magpie-cli-linux-arm64"
      sha256 "5cac3420a3b0e60b4e6c848ce7694c58fbe5f6656b1f32b44622b0a768b79727"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6522/magpie-cli-linux-amd64"
      sha256 "e70671b49021b9503402e9341ad0bab8c447c80692df2ca85572e3905d95a02b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
