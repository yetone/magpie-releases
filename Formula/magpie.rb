class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5162/magpie-cli-darwin-arm64"
      sha256 "7609efce544d0a89ca9a9c902555551ff6e2ffcd5a8ea674611ee96a5ae26c23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5162/magpie-cli-darwin-amd64"
      sha256 "8d3d6f96536a98c6a152161ccdc9ab1c089fb3f586d1a33c8b179cee46f51049"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5162/magpie-cli-linux-arm64"
      sha256 "fcf0980b9a96eebf85669847f75d28fd70b0877d2e7165e9980016a4be9edf4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5162/magpie-cli-linux-amd64"
      sha256 "7e0122c773ca3f1215214ec9c9c395472d5f291d93b78b62e70d1a5d1341d697"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
