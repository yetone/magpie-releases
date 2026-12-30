class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8082/magpie-cli-darwin-arm64"
      sha256 "efc91a8ca4613843b117f352e6d99d22dc3ba10c3d0dd18e5d45d5170657a4d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8082/magpie-cli-darwin-amd64"
      sha256 "03bfc381bae39d87b7ad47100e9c1231426971657581729f655d9318586218d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8082/magpie-cli-linux-arm64"
      sha256 "34c9edcce7746e2366ee05a0a32da4698d8b1a28e292cfd3cf7c931ce4108025"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8082/magpie-cli-linux-amd64"
      sha256 "55db9b599cc4dad8fbb7dd80ac787501b1ab659858bdf4799788e7007d9013d0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
