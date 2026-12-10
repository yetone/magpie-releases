class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6073/magpie-cli-darwin-arm64"
      sha256 "7225fb7f5bd0336f8263c9c54d6a704d587f989d575d8b2615891fb450cbd9cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6073/magpie-cli-darwin-amd64"
      sha256 "9f678ce14c73acd8661a10c9f2472fa320083c464a65f405440da3037b35885a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6073/magpie-cli-linux-arm64"
      sha256 "5b92dce51f7e38d6601391edeeff65d85d56f19d4a86ae2b4473e4e03c7f7a64"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6073/magpie-cli-linux-amd64"
      sha256 "13b83b20487d016d3bb5e6b514f23e3df5eb716f94614f81b06efb9f2c76101e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
