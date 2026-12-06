class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5841/magpie-cli-darwin-arm64"
      sha256 "e90d6f9553716453e3c676f3203b29975831d4322e764346dae3f4cddf5066b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5841/magpie-cli-darwin-amd64"
      sha256 "01f2edff87f63578cb8ab9e14ac597eba1e8f748b9146f34c8f9b0e023d4a0e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5841/magpie-cli-linux-arm64"
      sha256 "2ba4a00c11982e524d4044991389136a25d0cfd3a60d0c9f2e88df315dfb266e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5841/magpie-cli-linux-amd64"
      sha256 "a548c12b1524a16dcf6e1e3805c210c25c04a600baa1c582082dd5566d391ee5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
