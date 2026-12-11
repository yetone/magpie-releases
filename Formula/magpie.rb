class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6209/magpie-cli-darwin-arm64"
      sha256 "3134eafdac16863b4c303fb23ccf04a40227760b553bf5637b78fc22c1b71204"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6209/magpie-cli-darwin-amd64"
      sha256 "0b4c90932a6f10218b5617007624b20011f3ce0bdafae7c3bed8a56851777251"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6209/magpie-cli-linux-arm64"
      sha256 "71eb7b5cfc2ffeb0636ca9d2eb08dd7e58cbbb3628456c0d12eff1e20830bf90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6209/magpie-cli-linux-amd64"
      sha256 "3dc53cd13ebf5b9c3f83c504e15d3502635f156738efac957074b2f054389191"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
