class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7241/magpie-cli-darwin-arm64"
      sha256 "f7b0f54a0e545f9c83d92bd345a26a4e2f1c184f3a761c05a03c56df9ce531bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7241/magpie-cli-darwin-amd64"
      sha256 "182cb2073ad8c49ea842d7c1750e76ae195b692c3899c684c86266e2e48065d7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7241/magpie-cli-linux-arm64"
      sha256 "26ee808144f7c5bdfe3638e042ef15f610003a72f92f15795b221c426cf4ec19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7241/magpie-cli-linux-amd64"
      sha256 "de668bcd9740aa2e3293ece3c91b3a9b0626762ca3cdab4190df83a6011c3280"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
