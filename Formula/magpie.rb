class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5421/magpie-cli-darwin-arm64"
      sha256 "bcb4debc5cd6f10abd14e1afc78c711b053397d4bec39e569c77f8fbede21ff9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5421/magpie-cli-darwin-amd64"
      sha256 "15c96cba946dafdd0a5df02f5128075747c03fd85654e14e45521e6020275e62"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5421/magpie-cli-linux-arm64"
      sha256 "ef2671dd7ed98033ff6e9ac1a0a1510da15b83d09ca57580d01dc4164b573580"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5421/magpie-cli-linux-amd64"
      sha256 "cc78f374a16c8e1721d1479a87ab8bf25915dcb54fa7b35ec8a66baf0112ccf3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
