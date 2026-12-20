class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6855/magpie-cli-darwin-arm64"
      sha256 "6b890524d7dd99fcf998656e0ee3408d68a8eadecaf95b3d665afca300a5fa81"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6855/magpie-cli-darwin-amd64"
      sha256 "92bee6e79f357c577d3c953880241819be4629ea08f86dfb7e4be566a36473f3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6855/magpie-cli-linux-arm64"
      sha256 "f64dff3a8a33d31c20083fbbffa6dc17da89d672911665a449b074e74ad59782"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6855/magpie-cli-linux-amd64"
      sha256 "93a41f14e5750bcf6ed081c6c7baf1f06c6e1bb7b52407cf4a75b4744a509e1e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
