class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5685/magpie-cli-darwin-arm64"
      sha256 "b8effe0b5a81fe617be0432974c9bebd125e34abbb1153fb1b908f0592c6ee9e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5685/magpie-cli-darwin-amd64"
      sha256 "514b668a86f11b1ac885caa0447f65779af2b4267766b377d16f7c53a5183824"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5685/magpie-cli-linux-arm64"
      sha256 "4e32d4ec691ec41f49692d08f144ee24e53318d138562fa95443df461ea56d1c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5685/magpie-cli-linux-amd64"
      sha256 "4cec1ad56d420d7302581a6e4dbba3c70b3f51d7f8f99c43147a2fb775488460"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
