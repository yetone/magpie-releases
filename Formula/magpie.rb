class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7425/magpie-cli-darwin-arm64"
      sha256 "290d32a01897405d19a9bef92a2f3841997f72f62013103d04c356872400b7c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7425/magpie-cli-darwin-amd64"
      sha256 "504ae97cdac741f6f660f7cf65c296d4ebf71f3697693475008b6cb831331177"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7425/magpie-cli-linux-arm64"
      sha256 "2cb0cc5120c9f31e49504b5ea5f82da7dc2ea440bb9b957b4ec061ef251a113f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7425/magpie-cli-linux-amd64"
      sha256 "afee8f8f533c9a38bb0e61f35cfb004ec56f66667402c8707857a20e16c5cebd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
