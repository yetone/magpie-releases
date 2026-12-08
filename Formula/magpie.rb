class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5960/magpie-cli-darwin-arm64"
      sha256 "66bfa6abb75e617c42a1731431d27ddf15d18c5da7d49296573a12a8f2a4d7d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5960/magpie-cli-darwin-amd64"
      sha256 "7a26e24540e76281c080d15e30f6e831df63a003dd711d3cd31dd8929774ac64"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5960/magpie-cli-linux-arm64"
      sha256 "3b2885547de5c960f1d6487991707a9a21391bbeefd69c1a5c83e1d543a622b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5960/magpie-cli-linux-amd64"
      sha256 "a9c57f94c6ccf85d150f0270ff96115fcd1df1e67004cf21f8e62324939d5b5b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
