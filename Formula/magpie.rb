class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7797/magpie-cli-darwin-arm64"
      sha256 "9a0c3eea085bd9cf896a5235df787086990f11f9a669340a7d74ffc9dbffc8ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7797/magpie-cli-darwin-amd64"
      sha256 "1b614068da665d662cc96c8d5f79773eaed4273c24a4a5fb4e740d4e2b2e89e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7797/magpie-cli-linux-arm64"
      sha256 "05bd1db61f0b6e259436ee701020aef39de23d84a9e6dfca7e23ea5bf7b8a23b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7797/magpie-cli-linux-amd64"
      sha256 "d722cea4a88bd7af3666439c6813d312261b0d4ccb79a79fd7647191772b2ff7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
