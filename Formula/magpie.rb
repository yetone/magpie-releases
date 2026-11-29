class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5096/magpie-cli-darwin-arm64"
      sha256 "804a607d7d4d9746f07b9487f9899c65bbe53f85702c24f5b167803580dc284a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5096/magpie-cli-darwin-amd64"
      sha256 "a97acf0693b148d17a38a0c74f3c958539331aafe83f2bb07f41e60c3c5488dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5096/magpie-cli-linux-arm64"
      sha256 "5e9a4afb0183517f535432041725287e074ded78604ff0411aacc2077a527973"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5096/magpie-cli-linux-amd64"
      sha256 "02416664922502f8140ab3e4d911e76fb88d7903b6f4e25d7833a1a24fbfe83a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
