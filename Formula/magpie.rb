class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6659/magpie-cli-darwin-arm64"
      sha256 "a99cf0897c16e7a842a5963fec5ac54629fe6e8ae28d1c55f17901d6daaba81f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6659/magpie-cli-darwin-amd64"
      sha256 "4c2ca9ab8cee939dd28b59b77957d75fdee86ee975558a2cec96e1f484467363"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6659/magpie-cli-linux-arm64"
      sha256 "be2507085ad1770aebcef28d09dadd8aa5d4a83379a5183df9b905bb6ec8f491"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6659/magpie-cli-linux-amd64"
      sha256 "752c7245950072e111fbad06d80d4904d095fd81cc4da085c0f788c03bad0192"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
