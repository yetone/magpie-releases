class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6958/magpie-cli-darwin-arm64"
      sha256 "31aad42e1c4c836ca2661ee4ba8a6d8ecd0120a6d110c28f56013a701eef2080"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6958/magpie-cli-darwin-amd64"
      sha256 "c3c8500a71e8cd287209bf26df14d3e38cf2f7647889ade6c15fe6af78f1c2b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6958/magpie-cli-linux-arm64"
      sha256 "d1ae054d1ab149e52342aa2cae80502ab88eaa141ce9ada88b0a96f295ce99ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6958/magpie-cli-linux-amd64"
      sha256 "f1220ad4f2355a27f11f057ac291e8d8a59380f0c76102fe426ba4fd1db1e232"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
