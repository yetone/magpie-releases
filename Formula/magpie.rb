class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7611/magpie-cli-darwin-arm64"
      sha256 "49c0c220f40298153330dbbd432104ab000d9358ae99cec26e04fb03ed25fdfe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7611/magpie-cli-darwin-amd64"
      sha256 "a3f45e7bcda38b57c8b5d1865383cae1296570135a2d2dce8426d26d9ba5fc81"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7611/magpie-cli-linux-arm64"
      sha256 "1cf47aa062d4bf8116b8541e47912b66e6de69ee48db006d85523f15659003f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7611/magpie-cli-linux-amd64"
      sha256 "383ca0874759ace1a5638c45439b5165e2c8f2678c5176d40fd89ad3374e29b3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
