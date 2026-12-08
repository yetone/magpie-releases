class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5927/magpie-cli-darwin-arm64"
      sha256 "545cc86eefef990e72bf676856a552aef9a38d3e54c3735e946a67e44bac5eee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5927/magpie-cli-darwin-amd64"
      sha256 "7549ceb95c229f5248cf29b69ac09c498c7b692ec69723855d4d6b8d214dfd47"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5927/magpie-cli-linux-arm64"
      sha256 "afed11a0a9cc496f1f5cb025bb1d53f79f9c0e8ce37be5d21365a5c47538a890"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5927/magpie-cli-linux-amd64"
      sha256 "f7c5eeac7e270e1726014e073cebc0b16df65bf6979abd2dd121749a155d2797"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
