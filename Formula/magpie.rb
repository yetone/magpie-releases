class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6970/magpie-cli-darwin-arm64"
      sha256 "33a1335c0706d661da42b1298abb79c072103557e658b81cd69e180fc8d895b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6970/magpie-cli-darwin-amd64"
      sha256 "efaa7993085fde9825d10c605aa59db136a419e249e31bf6be716e414d29d9f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6970/magpie-cli-linux-arm64"
      sha256 "de3aadccdacf00f39c78eaca83db2a26eb9e2e4753bf6ae76ae4c14037f35dd2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6970/magpie-cli-linux-amd64"
      sha256 "9863fb149d90ac27e29aff3a87980d26fc0e517211a72ba665358631ea16cad0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
