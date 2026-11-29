class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5070/magpie-cli-darwin-arm64"
      sha256 "9c49df2e5e04cb9944b6ee9fe7121212c19e6cd3c4f1bb515c75c7c4fbbd7438"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5070/magpie-cli-darwin-amd64"
      sha256 "c37ef147cbda29d5ce3dfb814e32bcd1623ce7d553d5d87201013e5447d13c45"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5070/magpie-cli-linux-arm64"
      sha256 "321e93e1d7c0173b3b0a4562256753aabbd3df2f3d226556be7bed5a007f7d83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5070/magpie-cli-linux-amd64"
      sha256 "45224d8c33bf327f362459ebec16196556b58555b7f4efdc0c0f585c31aefcfe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
