class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6861/magpie-cli-darwin-arm64"
      sha256 "52c9b0b9ce465501cf1ccf42817d6a11c2b17dd65e98add706b3542c828b2af3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6861/magpie-cli-darwin-amd64"
      sha256 "f1458051ae8ee2f76986292b7e9e1773f1034e163b632de64259f2c0ffb110b4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6861/magpie-cli-linux-arm64"
      sha256 "c54c0dbf97aae717034456b112269c5f9878834362ffe98c286af863fac4f813"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6861/magpie-cli-linux-amd64"
      sha256 "ad77b52344ef79ccaf08586d010ac2fc9b863dcc49e89d6b2176418d02599ecd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
