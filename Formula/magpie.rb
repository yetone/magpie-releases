class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8104/magpie-cli-darwin-arm64"
      sha256 "d6972e3a9e99f870d5389072d0ab4b9b1ac7a6a3f9174fbf9e6c64dacd2ba42a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8104/magpie-cli-darwin-amd64"
      sha256 "bae1b27eff34ec4c031629f3f4aa177e5ccb2f83b02185c62990d54c1fc5b80e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8104/magpie-cli-linux-arm64"
      sha256 "44560766cbf4d44342b6ec301f47cedd920faec64c0ba1e7bdb6fa00af411bd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8104/magpie-cli-linux-amd64"
      sha256 "eb039c772c9f4521f05a8899ef60acafb3802cb24688678ad11990861d424775"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
