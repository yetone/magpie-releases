class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7979/magpie-cli-darwin-arm64"
      sha256 "dbf557ac8c3fb4ec9f5dd74a2b41142a85175ec5f4f8da7e4a7f52a7bc973e22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7979/magpie-cli-darwin-amd64"
      sha256 "ec977f69a21eb9bb1407c6691974f16414165371db21a9a7cb4752063dd5fefa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7979/magpie-cli-linux-arm64"
      sha256 "77755dac588783101061a017344235964c5167dc83e3347ba5139cb4dfb9a391"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7979/magpie-cli-linux-amd64"
      sha256 "dca5ec9695deeabe9ce4754c214392a60606fd961fb5b547893c4560adca06de"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
