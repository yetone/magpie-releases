class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7557/magpie-cli-darwin-arm64"
      sha256 "7bc32f266e5d4923e15aadcbe7ea5e9b2c42deed8532f933c5ccc681124bab8c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7557/magpie-cli-darwin-amd64"
      sha256 "9d68a11f24a7edf6cb13226f9f25f152e88cf565faa3c2cd12548368fa6e372a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7557/magpie-cli-linux-arm64"
      sha256 "647fe4ae5aac25570408c4f74ae4617eee6ba8930c67b572c0d461cd56b98648"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7557/magpie-cli-linux-amd64"
      sha256 "b61179edac6a7f98188b6c55ea916c8347634a184fadec5515d278f9d482fbe0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
