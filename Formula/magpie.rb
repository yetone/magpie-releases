class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5223/magpie-cli-darwin-arm64"
      sha256 "ca69ac22ea49007b286399a1a208d9ff90f775c63f37abe4a57c732240e66729"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5223/magpie-cli-darwin-amd64"
      sha256 "32451342cb8ba9a0704b086fc72c5a9b187759006fc2b8009b9977ce47b0fac0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5223/magpie-cli-linux-arm64"
      sha256 "435b6cbdd9d6cd6c3d53e506822c8b096f687d3649e0e3e2bd7666820c9beb90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5223/magpie-cli-linux-amd64"
      sha256 "d8124192088c34064ff1e4e2c049bf93b9b343726ef01ee0f4264aa7cdc7744c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
