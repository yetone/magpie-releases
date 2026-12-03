class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5554/magpie-cli-darwin-arm64"
      sha256 "3edd18a151c4a7c1c405f208e9e0697a69c14d9d95f9d9f58783966a7f0262c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5554/magpie-cli-darwin-amd64"
      sha256 "6b1b34ca3cf4c17a11ebe6df3dfcd8ed9a7ad5f1842b2c40a59bacfa4325bef3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5554/magpie-cli-linux-arm64"
      sha256 "1572e94221591edf727ea8f613150d894fc3123f0f7bb74e32c1afcdb6236387"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5554/magpie-cli-linux-amd64"
      sha256 "d1e41f27c0704dd23516c46fa74b1891cc720ac7a222bff3e59000894d6dd2c4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
