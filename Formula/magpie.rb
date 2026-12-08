class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5954/magpie-cli-darwin-arm64"
      sha256 "288aa023fffb0b0fe99fe5ea722d3fbc5eb5941100f83f44f273b71440aff9c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5954/magpie-cli-darwin-amd64"
      sha256 "4fcf1c7c275140401070fe136d6b68655e5ec8bc6aa3a284ba3b895d18f8df7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5954/magpie-cli-linux-arm64"
      sha256 "b2881cc64d0cdd9473efb47bc8224d7a9c7be6194b57a2313db05a6e90927692"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5954/magpie-cli-linux-amd64"
      sha256 "eed8efb91c290139f880d7119430011710f1ae600ab758f880ca908f0c899f1e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
