class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6325/magpie-cli-darwin-arm64"
      sha256 "3700e18a7fc2d4b5bae91532a3c5c98173a4ef9932213a47d7ec7bf7d9661723"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6325/magpie-cli-darwin-amd64"
      sha256 "a0ea324e800f6709d7051d7999a10b564dd2938a035690dedd884b9071fc58ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6325/magpie-cli-linux-arm64"
      sha256 "6b1eb730fce31865d987626df64248179e57dbc49b0cd09ea5fb0571b9519ac1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6325/magpie-cli-linux-amd64"
      sha256 "3c9cbf2bcfadcac092a71b507a2f3a5beda8fab9cc6842533d36b40ec19cdf6e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
