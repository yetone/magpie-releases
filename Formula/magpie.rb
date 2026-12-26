class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7730/magpie-cli-darwin-arm64"
      sha256 "58d3c863280d45abecb576421f370c146f829db12c3bbaf43a5730486fe77792"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7730/magpie-cli-darwin-amd64"
      sha256 "9dfd128211a95334a2f39841e4b8f3ad57840dbc6410536abaa4af6f2e5e261d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7730/magpie-cli-linux-arm64"
      sha256 "1721abb48479aa4b108ec1011b23f666e4f5c723b5bd63c29bc35251003b0283"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7730/magpie-cli-linux-amd64"
      sha256 "b01f79171514024645ec93806ad7635159658a59feb6f3b2190c7953950e8eb3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
