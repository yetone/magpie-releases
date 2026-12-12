class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6335/magpie-cli-darwin-arm64"
      sha256 "ffc27d2934ddca457a18da3563bcd615ce762f40f35b3fc4cc957df0c29aad3b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6335/magpie-cli-darwin-amd64"
      sha256 "40f789ec75dfc99a6740fdc5e59e8b665f1e233edbc7bd4834843e5f47faffd6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6335/magpie-cli-linux-arm64"
      sha256 "307538254113148de28ef14ac400c727bacb248661a497fb792a3531f03dcad5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6335/magpie-cli-linux-amd64"
      sha256 "af5f1dd5b512edc656cc7c81a2d885ed9fc50f8efb111906d1302208a8acde8c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
