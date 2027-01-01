class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8212/magpie-cli-darwin-arm64"
      sha256 "01b501e26f9007e026410eb633028091e1da56e1143a2c69d20dd4e90d4f3ea5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8212/magpie-cli-darwin-amd64"
      sha256 "9934a7f1cf17a9e073ad7d55a936a1dbb12df70f54213952793624abac2ec57f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8212/magpie-cli-linux-arm64"
      sha256 "51a7dbc5ecf46e586bd7fbe09f5b0ce4f71aee68555b4036a290280544b11905"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8212/magpie-cli-linux-amd64"
      sha256 "fa6793d9e42ec867f56fb935155bb1958f3f2a757e95b1e2914a49e16656ce23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
