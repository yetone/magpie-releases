class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6109/magpie-cli-darwin-arm64"
      sha256 "4771e04ee3f99247f6776ae00f3b383e1901578d9a4e2971896c0d3401805e1b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6109/magpie-cli-darwin-amd64"
      sha256 "78c739f64ec6fa8409940d9ccbc62abc97dbe56abd9dd5bf7e9ea824c272e2a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6109/magpie-cli-linux-arm64"
      sha256 "ceabea7dc68a8290e2623913da126f3fb301b5cb609573725eefed0c48c8ca01"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6109/magpie-cli-linux-amd64"
      sha256 "ecd4d2669bb660e6e90b144dc59d2612ca52d711f6a255aed3f30c70695f31ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
