class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7895/magpie-cli-darwin-arm64"
      sha256 "5f7e2f10786207d6b7a1f4805a44a31ac7edc1a8e96efafe2feb65947f22b37b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7895/magpie-cli-darwin-amd64"
      sha256 "5662e4eb037ca7bde304698c33ed1476aa435a43014d5dbd1cd5c84f7119386e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7895/magpie-cli-linux-arm64"
      sha256 "06ce1ea6e72cd60e0a1614b1cf995dd09c9966886fe62f82ae4caf4091c970bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7895/magpie-cli-linux-amd64"
      sha256 "fa9b1b746b7d6980facce35954b4bf6f7af0dcef98f28d2bf56a016ea64d2c04"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
