class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5092/magpie-cli-darwin-arm64"
      sha256 "cef0505cfd30e1793c0a21faf0cb0e296867c4a2c4138bd801bc25128509f35d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5092/magpie-cli-darwin-amd64"
      sha256 "caed0d75744a6e3dd12bb03375c526e8055b654e550aeb3451d5360778c8232d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5092/magpie-cli-linux-arm64"
      sha256 "3ad2271db7001aa8eea759ad9c18bc2035d37cafa1815ae4270c7f4b2b661f28"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5092/magpie-cli-linux-amd64"
      sha256 "99013da947230766deaf440d9c43cdd5621c2857266e9b78b0f730de04574294"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
