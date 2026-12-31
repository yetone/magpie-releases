class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8133/magpie-cli-darwin-arm64"
      sha256 "0afb9a83e1816130ce859a09971e1653060c5ca33f31906b0c9115fd4b58cc2e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8133/magpie-cli-darwin-amd64"
      sha256 "058427eefc310d4b4473243940ef9489358ab67035cdf347b3f8e9ec7fb84ec5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8133/magpie-cli-linux-arm64"
      sha256 "a44cb26a5af03e090850df5806ff136736b0c4b64fd41f668221c8163dba99fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8133/magpie-cli-linux-amd64"
      sha256 "eacfdf35503f582b844ecdf3e54915a7cd49104daffcf42b490304e1a64dcd2f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
