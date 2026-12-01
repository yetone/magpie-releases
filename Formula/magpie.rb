class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5240/magpie-cli-darwin-arm64"
      sha256 "bb33be292f883635986530eff2be955ef9cb7296c3cfb57a557ae24faceb482f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5240/magpie-cli-darwin-amd64"
      sha256 "dbcaf77818063cfc4802cbbc0eaabf2a6d6ceac693897afe18a1a25d5f63dd28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5240/magpie-cli-linux-arm64"
      sha256 "8aad568eee6fd2fcb6e9764daaea2dac99c2e9b366f89466d609373e58be74c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5240/magpie-cli-linux-amd64"
      sha256 "74b0c32011475b9cd9bed99af78cee96f45f0c1f634ade64128d67446f359147"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
