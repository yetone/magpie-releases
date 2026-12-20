class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6969/magpie-cli-darwin-arm64"
      sha256 "23f6bd72862f40b613492577bb2bfadf5b1d74b9ebb053690a7322e84fa6e901"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6969/magpie-cli-darwin-amd64"
      sha256 "e9b9849dc56f2ba671a6e2ca8fdabfbcf0a3404575e5ceb14b085a20937b99b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6969/magpie-cli-linux-arm64"
      sha256 "945d3de5fb2bc23ba674cff309f2849d8d07048e0d008f44edf3d6405f13b9bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6969/magpie-cli-linux-amd64"
      sha256 "65db6f2a93cec088ee703c576d7920dc9783380bbab58fdc3207a6a1bbf43c80"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
