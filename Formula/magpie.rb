class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7444/magpie-cli-darwin-arm64"
      sha256 "4702b82e5f415d3c3e625dc24860e65e264081f60dc221f334b4a3a8ed8e7a52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7444/magpie-cli-darwin-amd64"
      sha256 "91bb3046bc8fa1feaa4ba51b307aa84c3a64bd2a75ef6504787c51350b89178f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7444/magpie-cli-linux-arm64"
      sha256 "a3325fde64dbb42f821bf65dcff5fac088f5f9c8523836bf83b73d0582a634cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7444/magpie-cli-linux-amd64"
      sha256 "d59f86d73685e6e5780b01d2bc3be631c1cad7ab915081d408ac80839cb8dd50"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
