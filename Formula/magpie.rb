class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5165/magpie-cli-darwin-arm64"
      sha256 "18edfd3aa768a901238b3f41b5afe90ac9ccc9e3eff4a9b263cd6b4c73d0450a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5165/magpie-cli-darwin-amd64"
      sha256 "ba2f57adfc76d72e7aea70026af7af3448618af2ac5d04c0d6b78882a272f78d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5165/magpie-cli-linux-arm64"
      sha256 "0bc4d9c706203ccd725edbc234e10181d26552d3f3d61ebe5db90b8fef5f04b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5165/magpie-cli-linux-amd64"
      sha256 "a0567c82a87c8f503e88b0e4969edcaf9ec17317796d0f45cc69d1bd46d32e82"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
