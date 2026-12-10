class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6137/magpie-cli-darwin-arm64"
      sha256 "9d55e365af86c3f9713a2c7135a23c18d8de95afee8a692525d67d9038189d24"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6137/magpie-cli-darwin-amd64"
      sha256 "75a5d7bbfd3f722bfbae179024d32bb46c50d3691d13e9a42a816c7ac26b3af4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6137/magpie-cli-linux-arm64"
      sha256 "5f9369c1b7061d2ed2eeabbfb11f0e9c53ee425eec48663944f8ea852987e75f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6137/magpie-cli-linux-amd64"
      sha256 "92d4c2e12372479336d603b586dc486d049a010777269a3bef055923d1000905"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
