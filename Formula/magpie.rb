class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6667/magpie-cli-darwin-arm64"
      sha256 "a0f73b16783e0fd251d20da617431e78d067c9091a3dd39412a6cf34ff1e2c01"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6667/magpie-cli-darwin-amd64"
      sha256 "33fef5023c915587db5d4b12b97f8f1aa04f2ca38ad22f8e87c88e7d8f051b24"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6667/magpie-cli-linux-arm64"
      sha256 "5adda871ffe9cd121c3422645a4a46c0f427f1c3d7b96752b2c65f3f48e66a05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6667/magpie-cli-linux-amd64"
      sha256 "35742defad6c7db8e2e78ecef85767bb25792ba55baf8286c9feb126fc361fc5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
