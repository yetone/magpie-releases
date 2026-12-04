class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5613/magpie-cli-darwin-arm64"
      sha256 "96e64c958ed7e037eaeea0e997e4903858e8aaec6dbc42dfb44adc35a58d5e9d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5613/magpie-cli-darwin-amd64"
      sha256 "9fec5b2e24fe9685185e3c93f763d645ff718e2d290681f0fd4f24c1fa621d55"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5613/magpie-cli-linux-arm64"
      sha256 "11ff8ff4724cb639ad987383bd83d07b1b2684ead77c60421cbb31a33603330a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5613/magpie-cli-linux-amd64"
      sha256 "b5847b83a93a6c59bef71ee6b175c938155a6533759524ff6cb578aef1dce879"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
