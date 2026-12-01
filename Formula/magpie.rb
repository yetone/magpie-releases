class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5267/magpie-cli-darwin-arm64"
      sha256 "9005ebba00fc0d8bd7d314b979b8489177738d4bd48c5a04896e7bfedf100761"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5267/magpie-cli-darwin-amd64"
      sha256 "11f9d1bcb497a5991c96a2f2b8bf8c8d89d8713cd4577217eb4500e7e997b2cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5267/magpie-cli-linux-arm64"
      sha256 "67d34c727172c7b626c157c9ea0350dbbf9d0d3fb161cbad65976a1309b3ce0c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5267/magpie-cli-linux-amd64"
      sha256 "b3120fc4682bb25ffa01a00f469e4d13676733b65194a174f0d8c065a430ea9b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
