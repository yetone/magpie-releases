class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8231/magpie-cli-darwin-arm64"
      sha256 "7841249bc5893554a4289086d20118be2cdd735a7494d2faa77d695fbf09ea69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8231/magpie-cli-darwin-amd64"
      sha256 "ba569820152873105b2d2167c0f1e0af1f8e1c195bfe3a8207da4d7246992350"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8231/magpie-cli-linux-arm64"
      sha256 "3ad716cc2cdadc458872f029c21890d16f77f79ab675a80881eab553a68d14a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8231/magpie-cli-linux-amd64"
      sha256 "32c39051894740b996e28b9cddb54ce8f1408d7cc6c45903f130558473321b70"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
