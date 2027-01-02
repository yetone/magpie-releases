class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8253/magpie-cli-darwin-arm64"
      sha256 "3c02f566821db1b9e6f431cde7210259861eccbc8bc9fb73c6a7dc6f7364e998"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8253/magpie-cli-darwin-amd64"
      sha256 "415d43390b6734560472bb49a2c02576060cc48032d2b3e7c837fd6fd1c64dd5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8253/magpie-cli-linux-arm64"
      sha256 "f00c80b4ef973b8be176001a9c58c87f1e63751ba8c25cf28aa96aa09e58d520"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8253/magpie-cli-linux-amd64"
      sha256 "c3b133c38d42ebe0fa7e3a2cafee148a90b0b2150f69bf1182cbd62667d8d2f2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
