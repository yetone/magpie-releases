class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6092/magpie-cli-darwin-arm64"
      sha256 "f8c2ddc45c9905f8240f7d35e00a6241f718f427806ec4c82982bb1028fa4c12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6092/magpie-cli-darwin-amd64"
      sha256 "468e1d8d7b3f7dffc5b0fc1ebd89548b9cacaaa30599568b38ce14a731208119"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6092/magpie-cli-linux-arm64"
      sha256 "339fbacb679a6ba6b9cfac08ad9dbde755d68819bbe8d3fcc2868ff01d191033"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6092/magpie-cli-linux-amd64"
      sha256 "f26ba659312d95a6a7874a474e7ede24109b1843fae4e661c7becedb239e1aa4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
