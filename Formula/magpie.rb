class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6198/magpie-cli-darwin-arm64"
      sha256 "9e34d90cac34ffcba5db8769b5388969439021d4a5d99fb24a2f3aa000616bb9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6198/magpie-cli-darwin-amd64"
      sha256 "f2105abc0a5310e977b6cd67d9e06fcde0cffe5d5caeb5a8d62f7aed1cccd02b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6198/magpie-cli-linux-arm64"
      sha256 "1d803e0a073f2fbf0e20f404ea0f52506b9b4ea0a2a64d09d6a0fbe71dfc660a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6198/magpie-cli-linux-amd64"
      sha256 "f5995d175559336cf2115106a71838aae62411e424867112f41a684a53f2ce49"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
