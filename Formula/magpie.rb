class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6345/magpie-cli-darwin-arm64"
      sha256 "2c7b722b1f11b5bbffcac4d0d1997b6aad1bc402f1818c86d7f741f566748c18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6345/magpie-cli-darwin-amd64"
      sha256 "6143fb913b343b834236704e2ddff52824b9ee6df0c64948caaa5360165ed225"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6345/magpie-cli-linux-arm64"
      sha256 "f395085d80d2beae4cbd06faf3672bc98d97802a95d469319fbb78a90fb1a5bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6345/magpie-cli-linux-amd64"
      sha256 "a2c79431288af6805c9ebb6710d4a47bcdf223c016b5ec8362a56b38d4eea33c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
