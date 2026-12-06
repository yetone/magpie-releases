class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5809/magpie-cli-darwin-arm64"
      sha256 "fdb2e2706c293fc7a5f403033768a499e5083ca15f9b7e5a228ccfbc993ca45c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5809/magpie-cli-darwin-amd64"
      sha256 "124cadde1e6036a5d61a2a7068451376e05c2b953934079586607912b0d9f2a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5809/magpie-cli-linux-arm64"
      sha256 "e455b9358ba4e6dd5e5811f181c666baf8935c7a6b3f40f37aed0dd77758af0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5809/magpie-cli-linux-amd64"
      sha256 "6a167e295246f1204415200cbb7fa040bbbf089072425be6a588088395f3d0d1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
