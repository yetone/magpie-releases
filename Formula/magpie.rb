class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6702/magpie-cli-darwin-arm64"
      sha256 "f03fe1dcc64fb0044cccbf1f316ca1733d65f95491898ccfc30240a668d1829c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6702/magpie-cli-darwin-amd64"
      sha256 "11da2c2b479769d8e66652452ae56bc230696d5202d22196f8de0c6c818846d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6702/magpie-cli-linux-arm64"
      sha256 "8cfe0b59a1b77085aa4232e3468ff9ddbb87a482456e2e6de8aecc33ca1c3d3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6702/magpie-cli-linux-amd64"
      sha256 "d427f92688a1747cfc757635acdcbe3dea57ee7989879be2673fb2806f2b351a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
