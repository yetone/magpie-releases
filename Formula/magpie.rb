class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6158/magpie-cli-darwin-arm64"
      sha256 "19a436509eb46058b06c8486ca11a3a8d45dd4ed33cf6ea5cc0f68befc3a370e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6158/magpie-cli-darwin-amd64"
      sha256 "69bed10540e74fdcdf4d7a7154b08056922ecc6f9bf767aae8a85f904c17b905"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6158/magpie-cli-linux-arm64"
      sha256 "764aa21e2662f23ea93d792df9cf65523b2f4366e95e62dbb996b7fb9bc29e06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6158/magpie-cli-linux-amd64"
      sha256 "18e6af30a92fe9df7f4a5f8d23beecb192997c5a22124715e3f239943a8a8b40"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
