class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5199/magpie-cli-darwin-arm64"
      sha256 "8eb7eb9bf8a3a1581ebecb869ddf77c5c5e2c99db9fab6b6fd1eeb3c997f8960"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5199/magpie-cli-darwin-amd64"
      sha256 "3285d5da87f262d721425164b8137824caeede947cb1c646f6a4b3754eea0c85"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5199/magpie-cli-linux-arm64"
      sha256 "9d2fe788159a3b14e1b7d19efd72ab29c2cf36d0a3b0520031eefdeda1e9a8a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5199/magpie-cli-linux-amd64"
      sha256 "29a03aa7651b94d6872f33bdbafede549476edb72196dd8d7de67c776e88142a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
