class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8064/magpie-cli-darwin-arm64"
      sha256 "db9d4b1abe3769f9b4b92cc748b31f212f71146068a856528d94e64a3526d226"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8064/magpie-cli-darwin-amd64"
      sha256 "ac76a0cc8a07477dcaf75644957ccd5ea31044c483a4c6346cfc23a42b410aeb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8064/magpie-cli-linux-arm64"
      sha256 "2d62a6f5cda935f4592796265b9ac3cb84195b29ea812fd998c6a8fa87867f3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8064/magpie-cli-linux-amd64"
      sha256 "dd21783c503cf45b439e0eed9acd96610aa0a212625bb5ad43e69b939740d989"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
