class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7152/magpie-cli-darwin-arm64"
      sha256 "887e9b22a74ccce4dd03fdb6e07ad45b75a8efdd47a440bf8d282ad0759b3015"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7152/magpie-cli-darwin-amd64"
      sha256 "ffb874f4e8c94fc3a13d1b9d12023722456c04a87473f5e21f0786629102a092"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7152/magpie-cli-linux-arm64"
      sha256 "8c45fef4eaf55f3b879597264df13fafdef35079c30894d3f6ba3bcc764c01e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7152/magpie-cli-linux-amd64"
      sha256 "53a13092caaf00636a5ad500fe1194fb88288c8f75f8ac5a0a68aa74997b85b4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
