class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8246/magpie-cli-darwin-arm64"
      sha256 "9ce8a521e69f38fdf4b45c68086947eb0520e420bab3253bc1be6080c0618b57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8246/magpie-cli-darwin-amd64"
      sha256 "baec462141e760074e0406464fc48577007425af801889ba440c6e9e9952810d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8246/magpie-cli-linux-arm64"
      sha256 "92f5d1f86a38a42ede5617318a31ac3e2ea90b43cc1796f8c87a60af971712e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8246/magpie-cli-linux-amd64"
      sha256 "bf5a19ec9a7063b3c8dfef4d64a3d2a79cd1fbeb6c171768ea31e5bb493833b5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
