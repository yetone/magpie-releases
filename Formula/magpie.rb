class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6503/magpie-cli-darwin-arm64"
      sha256 "2375d875b1292296674e6a2f9ede819cd90993895d67c2ba3ae12ab33054a967"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6503/magpie-cli-darwin-amd64"
      sha256 "815e227b55874c50567c784b6e9f44c6aa646776bfc0c718208530cf1a9515f6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6503/magpie-cli-linux-arm64"
      sha256 "7bd3846ad54b01c21551c4ecb5b4ba47efda907a611dd8ed3b8eabaac8306fee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6503/magpie-cli-linux-amd64"
      sha256 "d948ca85ef1858a348f83ea3652e7d649ada056681713bd8bb7ed814f0b890cb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
