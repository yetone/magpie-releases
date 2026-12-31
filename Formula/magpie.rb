class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8120/magpie-cli-darwin-arm64"
      sha256 "08327d2270967d0f5e889b40cef4db99f040baade42149f7fe2486b0e6b20e9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8120/magpie-cli-darwin-amd64"
      sha256 "e11c2a07f0c8f9602ab0d0e3890b77b3e170fd85a01092ff2a333616e53a973f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8120/magpie-cli-linux-arm64"
      sha256 "11ee2dff2f6e16a7c9da0278350fd92241a52db76a660cac58432dd8aab894e0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8120/magpie-cli-linux-amd64"
      sha256 "47cb616aa9d223d1af3f2fa8f4dbeca3fa584f837aa764f954fc03e6de39acd9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
