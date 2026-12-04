class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5618/magpie-cli-darwin-arm64"
      sha256 "71bbb103a492c744d0f5ea629780b9017f804b96f02980c889967316fb238a5a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5618/magpie-cli-darwin-amd64"
      sha256 "b42d46064bf57b0104bcc1bf67610441d8ec4efd8ec12fb1484d05e87adef4e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5618/magpie-cli-linux-arm64"
      sha256 "06c600546af5697fdba311af4fc447e75f1494bd16345ac3a70f69f125b0aef8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5618/magpie-cli-linux-amd64"
      sha256 "d6846fb984c683315914c22cbc7a55adfd4e27190cf6666a23d66d4ca8786810"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
