class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6281/magpie-cli-darwin-arm64"
      sha256 "e1e41691c9e16528cc9e36e919e32304e5ffb3d513f4964d2382f993111dc801"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6281/magpie-cli-darwin-amd64"
      sha256 "5b21670c56554a7406f687369fd687ac764e6e921b5bebc1dce8b67a7e92de2e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6281/magpie-cli-linux-arm64"
      sha256 "24a1df51eeb31a9cd0f31670dde4f49bb84d3ad7f585988366ba99843eb240d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6281/magpie-cli-linux-amd64"
      sha256 "435305212664f7811dd9b84d9d37b71f1c42f98321121f1ad06cc82f7f6825dc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
