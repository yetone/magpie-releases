class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6193/magpie-cli-darwin-arm64"
      sha256 "e6026d24543ab794160cd2854b58941cbb0ecc52c6e2540ca9fd4c6115783d20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6193/magpie-cli-darwin-amd64"
      sha256 "91b7f8b724d4dbefc7c5fb28ca6ce65281f68ef10126f1d4b8a17bfde33918f7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6193/magpie-cli-linux-arm64"
      sha256 "f352aabb09c9aea62f5f6e7bfa3bde98e8d4b0cfac1a44b046a201f7ea3de1ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6193/magpie-cli-linux-amd64"
      sha256 "7ca79a8ae4af856eaefa5e4a00d093a7d561d046e276ca18a981983bc2f1bfc0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
