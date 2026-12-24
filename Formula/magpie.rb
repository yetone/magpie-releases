class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7505/magpie-cli-darwin-arm64"
      sha256 "7a8c013a00b8cfa7804f69a0aecb377751b6d9be8e43b1a16e58e716b63f84ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7505/magpie-cli-darwin-amd64"
      sha256 "cf982c55b90ec111e960aab120f630c2f41604aadd0ba85a0b1066fba2e0bf9c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7505/magpie-cli-linux-arm64"
      sha256 "0f43ebe6ba865d0406fabb16918a08d2162285474eff3d708670be7383e2c24f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7505/magpie-cli-linux-amd64"
      sha256 "c46934b84ae0c779b9011e739142a60d25d7364f78b4de88df3da0046559b2bf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
