class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5255/magpie-cli-darwin-arm64"
      sha256 "1c2b0a99d7824647c2a905088b3cb9ce241336eb588195b12724b51335f624a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5255/magpie-cli-darwin-amd64"
      sha256 "39fdb1e4eb086439bf9f1aeecce463e90a78cf55e8a4a115a7ad2c0419cb9714"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5255/magpie-cli-linux-arm64"
      sha256 "63451424dc6bbaac5d1ffc816647f4e6c1ecbd8066aab295aaa388f61883279f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5255/magpie-cli-linux-amd64"
      sha256 "f0ecd1580403d92e7f74a8b81f6b22b45ca8de2d903edcad4b746fe24afc2a31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
