class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5857/magpie-cli-darwin-arm64"
      sha256 "1f9244229467daadbfa15ea6940bd246aeb7e080b846fcec88e18378ed4f88ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5857/magpie-cli-darwin-amd64"
      sha256 "f6fcf58cdb5f043433313885ebcee08e9b949560078b7f93fa63822bbbd5cab0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5857/magpie-cli-linux-arm64"
      sha256 "d702529b7ea520f3dabe780e379b91f82618b9b733f4ba1552a38eeb156ecd09"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5857/magpie-cli-linux-amd64"
      sha256 "3595064d8192dc5968c95b38e2d19ff681cb54d655955d1aed9d99ced11b0d69"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
