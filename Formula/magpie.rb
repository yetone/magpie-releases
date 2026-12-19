class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6736/magpie-cli-darwin-arm64"
      sha256 "57accf81df50187ed503c117016752fb3834225edcbc2c7fa3bd45706eaed673"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6736/magpie-cli-darwin-amd64"
      sha256 "458acac91674f8d5fb0aa1a04008ba70b559c127dfc60812212da8e98e8a7e5b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6736/magpie-cli-linux-arm64"
      sha256 "bc7d5aed1167028f3fed5678ee4e200feccb0c635a9ff52936c24aa31a3ebd62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6736/magpie-cli-linux-amd64"
      sha256 "6beb26db5eaafc7ba7b8c2d640b7474e8bc1f1899d8ab6d7fbb884d34adf4ba4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
