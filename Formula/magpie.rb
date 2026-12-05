class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5769/magpie-cli-darwin-arm64"
      sha256 "3ed4846fdadab9585540b78962d57515f6f51e454351b226a283de77fe09a31f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5769/magpie-cli-darwin-amd64"
      sha256 "252e69d9b1329d8bde47348e55f762e87dd0f01faa9efd501aa71c1132d69576"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5769/magpie-cli-linux-arm64"
      sha256 "a1b077ea625493d4dca615e863ef5e4b565188b10dd588cea31d0a5eedf41818"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5769/magpie-cli-linux-amd64"
      sha256 "82fdaed00dc50671aaf45bcd22946fec45a45cfdd1dd664fe6f2689c33f62e17"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
