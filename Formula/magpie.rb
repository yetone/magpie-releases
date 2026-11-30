class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5192/magpie-cli-darwin-arm64"
      sha256 "e8f4aeba9d767bd66903094d92bc326ddbefc09a4d1bcffc39db32cb0ecfaf2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5192/magpie-cli-darwin-amd64"
      sha256 "91f11c33cb5d6719c855fbd4500918cdf51f02f0200ba825625595a7bf9f2ff3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5192/magpie-cli-linux-arm64"
      sha256 "25edc3b5f695fdad306bb352d16ee387fc56dc21b7c4b5de130fe0b97d893243"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5192/magpie-cli-linux-amd64"
      sha256 "dcb070e49734f710f1c8dbc0d01d72abb6dec5f66e134fed93db4ffe479d5d9d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
