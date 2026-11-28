class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5061/magpie-cli-darwin-arm64"
      sha256 "f480bb8f848ce875a58b9d896cc51b57a3e8372ca93617415b39ca321d4ae9bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5061/magpie-cli-darwin-amd64"
      sha256 "87744f57febb58ad0b3943af2faaa0630cbb9453335a13f99c924c339a068084"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5061/magpie-cli-linux-arm64"
      sha256 "b5e04a9bbf57fa5a8241be502d05d877f97a7d66cda2534e00f632aa6a09903c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5061/magpie-cli-linux-amd64"
      sha256 "15a9c11e765fdd0ef72166fec4bbdfac7cbd8744cc12c89b272913452a8a265c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
