class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6080/magpie-cli-darwin-arm64"
      sha256 "868475e1db7d3c29191a9209791dfeefd14d1b9b0061390f91223c0d3df18389"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6080/magpie-cli-darwin-amd64"
      sha256 "debad207f3268ab51e75115be31c16ef108624769888ba64d68256bc86f32a80"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6080/magpie-cli-linux-arm64"
      sha256 "a7b1ffff11502f6d0c0c9ab1db31d9ce10fb025433ad3f9b0eae0671084c63ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6080/magpie-cli-linux-amd64"
      sha256 "eaf5af47cb075893a6925ff1708ee51b15120fe0ad9ed75cecbb657116fdc387"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
