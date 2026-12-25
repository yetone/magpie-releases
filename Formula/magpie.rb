class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7665/magpie-cli-darwin-arm64"
      sha256 "a9dcf7a6727dcc59e3374a29e4af1cae0b85cb861e92b1e4353a2e5e0302645b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7665/magpie-cli-darwin-amd64"
      sha256 "7c54d720284898e254adf0d80c011cddfc9c470f409dd74e6c4e18088458b7d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7665/magpie-cli-linux-arm64"
      sha256 "61b54b5bd2c8a3fa51bb992eba9f7b45db47e13566a6937a2991105fe18085a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7665/magpie-cli-linux-amd64"
      sha256 "7349508533cdc4b5e34e90de1a7a69d28a3596bcb2b8ad2ade3b871e29d4d79e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
