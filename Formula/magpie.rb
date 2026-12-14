class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6471/magpie-cli-darwin-arm64"
      sha256 "68d1be63a6cf65d5455ef563b91d24844610b729d49717bda2aed8a42825ec71"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6471/magpie-cli-darwin-amd64"
      sha256 "aabf4f4eb602e6e58761c309e856e0d44e8e226a185c8aab9e25b531f9b0623d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6471/magpie-cli-linux-arm64"
      sha256 "26ee865e8a2c473290e769aa9d15f31d95189df6dc751455b04192ba62d12dbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6471/magpie-cli-linux-amd64"
      sha256 "7cf0dce46df3a0bc3d7e066c66d168b9260f1b4dfa6527c39381b6ab9c84e22d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
