class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7209/magpie-cli-darwin-arm64"
      sha256 "959cb537bca2160e4584474de9e09ea107e3e6ab4675fffbbec41496b973f32b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7209/magpie-cli-darwin-amd64"
      sha256 "72161b163ecb87e5f256e38d464b48f122d96412dec68f6661ac7bd1921fa0ee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7209/magpie-cli-linux-arm64"
      sha256 "639ada97fa6462aee698403e0927c21f5012a72e44053e8302c820dde0b053d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7209/magpie-cli-linux-amd64"
      sha256 "10ff908113ee10056a5c36648f863ed5f6e2092e29e5bcc4104ec5f21cda992f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
