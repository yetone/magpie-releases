class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5074/magpie-cli-darwin-arm64"
      sha256 "131eadee17ab8a4cc956b2f4f2eafccde04ab99ae705f5f50f5ec2dfff822a19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5074/magpie-cli-darwin-amd64"
      sha256 "f6f31342d2007ae5e70366e7860ff22576b6c1ff9a38dc8edce492e553100fdf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5074/magpie-cli-linux-arm64"
      sha256 "448a3c96e975a8b0577120530fd8717e4741b97cb674eca2e84acf10c012d14e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5074/magpie-cli-linux-amd64"
      sha256 "dacdd9b104f026802925965f0eac0cab9933a821375562dcc91b747b8230bea4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
