class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7700/magpie-cli-darwin-arm64"
      sha256 "2163eb69ea1e4af45cf6072da95fd140837675426a8600df65f979192a7882f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7700/magpie-cli-darwin-amd64"
      sha256 "4a5c18e51150abc43b779d6f2856f32b1f227db12c9a9b8d9561c8232347c2f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7700/magpie-cli-linux-arm64"
      sha256 "cb7b12b46e167ea2a1cfc52f7cd2d3304705b458cac804d7df1b661ff08f1429"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7700/magpie-cli-linux-amd64"
      sha256 "d685302f3296a5c58e27641a5ad0bce8aa57c3b35f0fca001bb336d2ce1d94a1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
