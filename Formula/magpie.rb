class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5125/magpie-cli-darwin-arm64"
      sha256 "00929b8cb00692b81f71fcb8d82818e68c09a0bbb1b47b7e2c379c2bb9eef174"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5125/magpie-cli-darwin-amd64"
      sha256 "7370803ca60f30fc54cb66ed8188ef62e2b751c411031f1d7ae0128503e68e3c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5125/magpie-cli-linux-arm64"
      sha256 "81a4c979d573a5dc955dfddae32d8c6e1bb2d4e0339609803ee0a66f114be768"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5125/magpie-cli-linux-amd64"
      sha256 "d2b6118dbf174c8e61140ab22a72dfb1cdf2cab8b697539ed07c9acd5a960c9f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
