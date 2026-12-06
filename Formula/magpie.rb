class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5858/magpie-cli-darwin-arm64"
      sha256 "2ce8651ea3ee9b801e5f17babc305ad14073c27c17f1eefc8a6f7c209ee13250"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5858/magpie-cli-darwin-amd64"
      sha256 "657f242c3dcd1f9a2ceea26acebce12214a130c44576e9b64286157885124ea3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5858/magpie-cli-linux-arm64"
      sha256 "a31f60c63db5b90820cf6e47a8f41b3ea1637f5876ccdc7a6ccaa037d62af834"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5858/magpie-cli-linux-amd64"
      sha256 "27f9c7b366df93420035ab7a64813748a427d95b8df0bf4769008fc767ac4f79"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
