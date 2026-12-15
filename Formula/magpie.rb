class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6495/magpie-cli-darwin-arm64"
      sha256 "2f447e93ae1b27ed704fdd7042861f541f318b41cb7bec82757b86f2c40f2867"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6495/magpie-cli-darwin-amd64"
      sha256 "381b0dbc2ec48c51b2c3e9e7607cd1e03fd8359ad1c0c23d3464493056b3daf9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6495/magpie-cli-linux-arm64"
      sha256 "851357a30a0c6608e481802c6e55d9a755c5bf6af98b17371bb0efd8950269eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6495/magpie-cli-linux-amd64"
      sha256 "31d697f4a8edace09d7a93b1bf0659fc12b1688a616ca2a85097cda0edeffc3a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
