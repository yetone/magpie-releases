class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7850/magpie-cli-darwin-arm64"
      sha256 "248153ae490a2c29985a2ec77cd7e74d42a7d131d4d6e526488a6928160ecf7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7850/magpie-cli-darwin-amd64"
      sha256 "53d496a0b268ce4f5c61b4f55829d6b19b20f8f060b4d1820704421d32fa3882"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7850/magpie-cli-linux-arm64"
      sha256 "e799d38dc8687a5f978dd70293eeb50ca2cd6ae36c39aec5d52368aab123ba1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7850/magpie-cli-linux-amd64"
      sha256 "64ac5b3a1889309ec0d3cc1e0489d6b15503b2f7f54ff1a9cc69da3bbc18ead0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
