class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6251/magpie-cli-darwin-arm64"
      sha256 "36cab4e1d40e51785c68a9d0b4bff8e323cb020c981b4afcffba6773baec5c22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6251/magpie-cli-darwin-amd64"
      sha256 "9966f8e9d6f1fca7d3665036e140da692ee9aa31f956963fd2ba498bdbbd7200"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6251/magpie-cli-linux-arm64"
      sha256 "dc2ae679e5d8d013a8fbd2d79b05fa082fd05deda5edfd3093e77564437ebb69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6251/magpie-cli-linux-amd64"
      sha256 "8483b584c1d64c53896b5e73a1d6c2ca83e5061f5703edb969a406c360a083da"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
