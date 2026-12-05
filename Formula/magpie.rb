class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5770/magpie-cli-darwin-arm64"
      sha256 "70366bcff70c416c6d20b778f21d575277ddc243c2cc297631c77bb43eaffe8e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5770/magpie-cli-darwin-amd64"
      sha256 "8ae44438e0ae02dcdd41a6c0fe906a331256d0519800884aa87ff636015b000b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5770/magpie-cli-linux-arm64"
      sha256 "e0a27bd2828b78b25e5521d728ab56c14a9b3deeca3433ff635de792b078c31d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5770/magpie-cli-linux-amd64"
      sha256 "dfb50233b86ee522a831e7aae757c47fb7fa9ae66a78f19734960a1f1b2fc6c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
