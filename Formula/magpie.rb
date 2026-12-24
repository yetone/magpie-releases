class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7389/magpie-cli-darwin-arm64"
      sha256 "82a65d045214dc382818b7cb5da4b70c28d8b6a78a2a014fdfd5aa3b0c89ddf6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7389/magpie-cli-darwin-amd64"
      sha256 "2b528c140a755893c93d8f1b3cc1e9d1fde3b2e64103bf92217b78635d2b4ad1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7389/magpie-cli-linux-arm64"
      sha256 "985546c30dbf6806a4e4e86600015d2e4975179aed81e64c9970e5996cf29fbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7389/magpie-cli-linux-amd64"
      sha256 "c6b8363ace5d04cf9cd7a1f9c7c6603715e8bcf39857ca1eb082e3e1bd403c31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
