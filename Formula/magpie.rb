class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5196/magpie-cli-darwin-arm64"
      sha256 "317f11414a2e442286a2a1c76d5387f19cd2ebf1f75c859fbc3df25f36386695"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5196/magpie-cli-darwin-amd64"
      sha256 "20a8d6979cc6f4919d1ebc7fdc3c092fbb4579b70b540ec600e2c1d4ae1dfbba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5196/magpie-cli-linux-arm64"
      sha256 "dc7bb49aaacf6b48e3951be7857f4a392e7dbdfdc74527b02aeafbcad74d5a69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5196/magpie-cli-linux-amd64"
      sha256 "023ef4ce788cb7d8314ff938664b9939aa985a27c18c6c1faf7d8b1f109e7c09"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
