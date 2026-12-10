class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6075/magpie-cli-darwin-arm64"
      sha256 "75168fb67d7f2e3ea0196c2e68ba1177dbd9000763db7915f9ee2ba3e2f57ad5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6075/magpie-cli-darwin-amd64"
      sha256 "d7d9dd8266fb3333d5fa8cc7a997a3b88f61583a76c779c8cc3ef9c86ce74ee3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6075/magpie-cli-linux-arm64"
      sha256 "f75ac18ca5587c05c444ad36e4872566f5f20ff12e0e7a0b73dc20d0427f0f1b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6075/magpie-cli-linux-amd64"
      sha256 "5094ad16ca1e2764aacacc0d550c03e5d9a5b7ec365181e50d48045b29852145"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
