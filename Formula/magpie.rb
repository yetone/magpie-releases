class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7480/magpie-cli-darwin-arm64"
      sha256 "d1a3a402d10eabf5bd702c7c7376d693dcee9610991fe1843f03239b940b20bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7480/magpie-cli-darwin-amd64"
      sha256 "f56183a3f16c46fe82c0f199023e51e4b46aa240f81188ecb188815726f6c163"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7480/magpie-cli-linux-arm64"
      sha256 "0c1b2a969882b9b6e5350786a8c2fbcc18fe2807e169beec03dde7b2c17f700b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7480/magpie-cli-linux-amd64"
      sha256 "69b7d4e8bb30f7569b7d1a0b8cb0e41f128f0773b2e77bc7f1ae6b69c4a5198a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
