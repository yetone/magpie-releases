class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7376/magpie-cli-darwin-arm64"
      sha256 "d5f60aa1b2a3c7eb75043b1a00d635c6c726854a5e338d4438f3420cf359fa53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7376/magpie-cli-darwin-amd64"
      sha256 "eba6158e54c4a7185bddab46c8a99fb7b0637ae80a6338ed47c7d9e225de017b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7376/magpie-cli-linux-arm64"
      sha256 "4bba20291f2e2792d11127917739c55ba2829283de92d6fa371833a6a6d4c53d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7376/magpie-cli-linux-amd64"
      sha256 "2d7d10fc3a8ff6629027ef8f1997ff980b4d96f5f815f0e863d8799d10ea3638"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
