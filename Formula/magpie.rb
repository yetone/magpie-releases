class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6509/magpie-cli-darwin-arm64"
      sha256 "12d1a95bfcfb707c941bb97f810ce5170bff06378b7d3e581d11a79bec9f0a01"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6509/magpie-cli-darwin-amd64"
      sha256 "4830b0a50c692659b9d44007b1358ab59eaac67a36842726e190ea3cf0936e0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6509/magpie-cli-linux-arm64"
      sha256 "1c69ac46dcf6bab1d9ea35916eedb7dcc5dbedddcb29d8ed5ca6d5e9550c9d5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6509/magpie-cli-linux-amd64"
      sha256 "3a69d4f7c0d613b09c72efb75be32efb5a483242d729977fc7e7e60258e8238b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
