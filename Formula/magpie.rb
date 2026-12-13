class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6393/magpie-cli-darwin-arm64"
      sha256 "7bc7f2be14b86f53c509179d0b26a8f73c50384d360e69d14e83215ca2793156"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6393/magpie-cli-darwin-amd64"
      sha256 "d77ce60694c5fae2956994852a6e3edd6211aa7dcbc8f2605da23cd9a1683101"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6393/magpie-cli-linux-arm64"
      sha256 "279791b7306d4634f1dd2ca3ab652aa5a181f579b4dfa82d29041a22d6c35fdb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6393/magpie-cli-linux-amd64"
      sha256 "044b1ee2d4b087d685681a21dc72250946abbb3386152b8de6d7b908383db42b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
