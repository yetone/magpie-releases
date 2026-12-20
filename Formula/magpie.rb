class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6916/magpie-cli-darwin-arm64"
      sha256 "b94c071e10807efee739c9fdd429b529c37559337a814b064f34d54ca02262cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6916/magpie-cli-darwin-amd64"
      sha256 "d2351d947375fd91bc6003b102bf8ee74b100e921146b4aa64e89130377bb3b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6916/magpie-cli-linux-arm64"
      sha256 "4070036d6be5e65b4a13fd6b3deca0e2f0ea9cafc5fb609529b3f01b2b1dcb1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6916/magpie-cli-linux-amd64"
      sha256 "9880802e987a045d2ab9dbc524ae86f0c363c8dc765c9f913e7fced6903eca8b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
