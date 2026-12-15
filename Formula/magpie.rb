class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6491/magpie-cli-darwin-arm64"
      sha256 "81d0ba94f82598035f9a60f38132553b89c1aa2a50d34c09f028fb37a46f9646"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6491/magpie-cli-darwin-amd64"
      sha256 "ad056cb24107890da61a51569adec7dd1debfbf217603186fb155dce05c17ddc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6491/magpie-cli-linux-arm64"
      sha256 "9fea612590e50825f4a7e9fc8e493bed203448073d77b4b85bea07fa409055d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6491/magpie-cli-linux-amd64"
      sha256 "3049331e9e37a30ef2820faa796619e431307b512d75b4baf288d50b2344f3ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
