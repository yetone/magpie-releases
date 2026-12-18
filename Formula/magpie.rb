class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6694/magpie-cli-darwin-arm64"
      sha256 "f87ee89aa02eca7147340cd67f25bb55d308bacf482ee4777ee97508d175167b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6694/magpie-cli-darwin-amd64"
      sha256 "b5eff466e9e464c770dd4930ec5e8fa67aeb27cdfb3b9179758ab05f30b90fdb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6694/magpie-cli-linux-arm64"
      sha256 "52fb9aa2306d24c762e53ebb53584f0f2c5402d070123fdd809c8430bb34310e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6694/magpie-cli-linux-amd64"
      sha256 "2e0659911fec0018932a5c236e73c001faef4541e8b03a7eb3f95173c57c637c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
