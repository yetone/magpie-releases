class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7687/magpie-cli-darwin-arm64"
      sha256 "f833ee5e9deb08eb99148947066d2703ca36b73801dac301be436da4b1760e0e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7687/magpie-cli-darwin-amd64"
      sha256 "c7df1814e1b99340656a0f4931c687fe1ac977f0fdc381f9b66a1ad496cf6fc6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7687/magpie-cli-linux-arm64"
      sha256 "b6ca4e043163e250e2315f099caa73cfe430461353b1da9b89a9c10a703515ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7687/magpie-cli-linux-amd64"
      sha256 "fd2d3481dd8716bd5e73a0bc41db16f542a5349d488a61ff2a0e60aba4ca7e2d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
