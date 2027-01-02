class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8244/magpie-cli-darwin-arm64"
      sha256 "82e3b34feef6e599780d86cbeef457fed25b63bb9a858bdf5af1e25f83816292"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8244/magpie-cli-darwin-amd64"
      sha256 "9022ef7f400e75d9979e078a2c2a5215122daf77a21c36d66ba0278d614163a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8244/magpie-cli-linux-arm64"
      sha256 "efd1566d95daa46ccadb8c2e68572cde7519c12ed244f0e027bd3daff6b97011"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8244/magpie-cli-linux-amd64"
      sha256 "172cb31150eb14ed8b44f7fd4007d635012f3916885ebbcfbc6b0f3e5f891990"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
