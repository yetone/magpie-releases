class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6250/magpie-cli-darwin-arm64"
      sha256 "d6bc81de1e180b665f6111686649f00314fdf39e800fe06398dc315a1e307cd0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6250/magpie-cli-darwin-amd64"
      sha256 "a293bed7afbda7677b12d5966027f9615ff00b34eedb948670befaf31b924252"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6250/magpie-cli-linux-arm64"
      sha256 "e09005dd9c0c26887ca27fbc192715e86c5422eadcd631b82beabb92b0a4189a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6250/magpie-cli-linux-amd64"
      sha256 "ddae41df0228cc38b288e29c90f94ce158d07ababe9ed4697fe4bea1bfa186fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
