class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5781/magpie-cli-darwin-arm64"
      sha256 "6f2ec2e8c210cdff1050f7db4145e2f89bd25eeb80ace1a8afe35adf4a8a14db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5781/magpie-cli-darwin-amd64"
      sha256 "c99f7e33b1ab3e2ee73c55f5f1285ddc225dd61c0a3df9899ecceac0591be84b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5781/magpie-cli-linux-arm64"
      sha256 "ae2e44ce0f6606410eb031d2aef6dc87dcc5aac436decb21a26047487651982c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5781/magpie-cli-linux-amd64"
      sha256 "d9dd1802df4654c6fdfffcfdffd31b31744de8f3643f98f81e671cb7d5118e65"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
