class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6333/magpie-cli-darwin-arm64"
      sha256 "1c936af1629457855f2888fd682ca00790750fdfa5f5ccda0ce48077801bd38c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6333/magpie-cli-darwin-amd64"
      sha256 "1c80df27b8b082e07f60bce30bc907f851775833e3e1fdb9565cd0657b6dc5e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6333/magpie-cli-linux-arm64"
      sha256 "241fac1e33c6786abd25f688aa4077608f6e3abba1d585661ef321b6dcded164"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6333/magpie-cli-linux-amd64"
      sha256 "c9f1ab417aac6eb23776b90ddf62761a423f1c251a18d4d3c5a33b2c9ed6c8be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
