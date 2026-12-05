class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5761/magpie-cli-darwin-arm64"
      sha256 "7c46cad4f54504cec7d287ada4b6fb71cb47b04ec460d9584eff8a76e37a72d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5761/magpie-cli-darwin-amd64"
      sha256 "1f970b39b63bf2b10d91175abcc184c879f527401f752b16ffa7324f978967f4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5761/magpie-cli-linux-arm64"
      sha256 "026aa32cb3cbd7a396ec9f201b2679172b944c5f4e0e73fe038b166ab4832d6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5761/magpie-cli-linux-amd64"
      sha256 "079ea82c3d66bbf39d546cc84a6babfee266428ad636d421944488ca25abfe2c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
