class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7947/magpie-cli-darwin-arm64"
      sha256 "533de27a1c5f0e6caffba0e81c43b12b0c5e7f2685881cb5664d84557bf524ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7947/magpie-cli-darwin-amd64"
      sha256 "a9be877f8d3c288d6879c7f52e5e2059acf8ebe1688f3314219bbd34ed5119ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7947/magpie-cli-linux-arm64"
      sha256 "ce8838a082a5e3432c447bcf2978d47fdd988e6a4b1db11651b3a721fc20e75e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7947/magpie-cli-linux-amd64"
      sha256 "7f04dfcff16947b413d2eb9a8e4d783ccd3f9df4a9879ae7e70be92d30e61f8f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
