class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7760/magpie-cli-darwin-arm64"
      sha256 "bbf0a3b3f49a81623e3672e2d74da55ca391aa8c437a65b1edf26b91c4b5d102"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7760/magpie-cli-darwin-amd64"
      sha256 "fc8278980caf34effb94ae9d48e5916eeb8a715c5e17ea49f95390cdece0d14d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7760/magpie-cli-linux-arm64"
      sha256 "d2dac928029a8579fe0fe54e662a825287ad9dddef18ffed4c13ac07ae81cfc0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7760/magpie-cli-linux-amd64"
      sha256 "a0077bd85990223728223c31154f588b424d13c228449226d2e731f659bedac3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
