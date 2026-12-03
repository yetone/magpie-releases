class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5470/magpie-cli-darwin-arm64"
      sha256 "92af6cb78e482e6c8c9ff3096a42c46795ea8273e5fdd06692ede8ee8a1040fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5470/magpie-cli-darwin-amd64"
      sha256 "90635293870f94be990473f13b29d220917bea25445ec28134491683f8d94ea1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5470/magpie-cli-linux-arm64"
      sha256 "84230a887a21f8813a52a26a5f3a669cd4aecb74dc79d867df811f68572aedb7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5470/magpie-cli-linux-amd64"
      sha256 "ddc5c837c7c03f837b8ff71f79e7e500609f5ec4b1dae0b86e2221e1d9718a36"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
