class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6651/magpie-cli-darwin-arm64"
      sha256 "81f34aa69d88d5070af78b56703288891c4c839fa8759ae4df8c6870a4b24f9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6651/magpie-cli-darwin-amd64"
      sha256 "a3687bec0c8540cf0121492b32299818c2dee437fffdaa430e9f4f320b543d77"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6651/magpie-cli-linux-arm64"
      sha256 "165e80975793c26c7f0d07f725e2a6a823e79bbd033a10c3bb94656cebb39733"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6651/magpie-cli-linux-amd64"
      sha256 "da8fc1364600723415c6103932a0abb78b5aa623b7eaeb55980e8a6ff193bd72"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
