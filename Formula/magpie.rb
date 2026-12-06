class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5796/magpie-cli-darwin-arm64"
      sha256 "3f10d947bf4bf1591af364b5c3ba98092d523671845875e6bf640e2cc77cf205"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5796/magpie-cli-darwin-amd64"
      sha256 "8434dde9a3a5d9af09f1702c8873141f3c628a39f165b2e531903a50bdf3623e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5796/magpie-cli-linux-arm64"
      sha256 "2cdc430c4c2a67d9093d4ce5d9be9b4f2337499a69dff74409b82c2c3cf4f9b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5796/magpie-cli-linux-amd64"
      sha256 "f8eed41ef19bba9664b9dd76777fcd6466f21c811847f6fea7da8a6c71bb83b2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
