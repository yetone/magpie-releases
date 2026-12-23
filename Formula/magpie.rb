class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7195/magpie-cli-darwin-arm64"
      sha256 "f0c617d615682209915e0424aa45234794cd2ab0553f57c13754c972ef485f56"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7195/magpie-cli-darwin-amd64"
      sha256 "aff3d0bedeb7a272b66d8597d7cdbe375b3a20e114e0474255297956dac5ef61"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7195/magpie-cli-linux-arm64"
      sha256 "5feffff5ca17806f42b6c96c9ad4db63c681cbc37fccf67cb9bb30002a4b5b89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7195/magpie-cli-linux-amd64"
      sha256 "ef6e6ae86a6c97959d6273ad5c0c93f472039616d1c28052c66a3edc61efc763"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
