class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8101/magpie-cli-darwin-arm64"
      sha256 "e309361eb5be8c16f0902b55686170f694dd4c53f442d175d686fbff79f3401c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8101/magpie-cli-darwin-amd64"
      sha256 "7d65dd6d2f76a1ec89cb0066c302133399998caa181d00a047a313e0e13ca1e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8101/magpie-cli-linux-arm64"
      sha256 "c73bbb0d731e6d6544c8f25719a610b65163320eb02b132941b92633a8204606"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8101/magpie-cli-linux-amd64"
      sha256 "d688269319b461636983301c8089d53940ffbf660245ac79071b84ae24c5492e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
