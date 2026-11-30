class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5226/magpie-cli-darwin-arm64"
      sha256 "824d1c9dd4da08873bf831639f6db9db634f1c93bc35d2fc6dc82e119e1d4093"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5226/magpie-cli-darwin-amd64"
      sha256 "5e43c6924d2edfb420f75f19184d7a4005209571b81eb3a626e6709bf4e9da4b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5226/magpie-cli-linux-arm64"
      sha256 "b1ef7207c72ed0a236b8cfb6e3d477f6142fd8c806e7e70d3a5857fc521eb135"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5226/magpie-cli-linux-amd64"
      sha256 "aa3a3b0cb2a4aa9d2ee944bdfc345c05b94653cec346465946ae7ada6b5406e8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
