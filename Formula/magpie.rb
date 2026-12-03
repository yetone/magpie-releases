class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5541/magpie-cli-darwin-arm64"
      sha256 "7462e24c42c71df369e31303cb405dea501c7b8d5e8883521cfd30e0dce8448e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5541/magpie-cli-darwin-amd64"
      sha256 "36ecddbc773fe493cdbd925090a9bef70b6ed27848457b89bfbcc70b53d1f865"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5541/magpie-cli-linux-arm64"
      sha256 "0dacedcf01b09bbd840b2aec424790fd37f8e9ff78cffdb30e79cc4508090cd0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5541/magpie-cli-linux-amd64"
      sha256 "ae4d7c9b82f6dac95055fff9cf507bcda86c97dc86ed17cdfd178119f455e1d3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
