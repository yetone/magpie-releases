class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6310/magpie-cli-darwin-arm64"
      sha256 "706469860819d6c1a5fe65c3c88e8650008e907ddca0417b131954e71b591a8b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6310/magpie-cli-darwin-amd64"
      sha256 "0b25eb4faa3a4da761392d12d862411f959d6b5633a3ae463e5c50bf25222498"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6310/magpie-cli-linux-arm64"
      sha256 "bba06d694dfab6dfb0a7b1f95382f9e8352847b55db354aa749f3f546e6febbf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6310/magpie-cli-linux-amd64"
      sha256 "49f308cbcea9d2c459a243c2aa2a3e304aa9531f89cc9fdfc17a48d7baf7ab3a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
