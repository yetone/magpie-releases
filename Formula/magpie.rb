class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5473/magpie-cli-darwin-arm64"
      sha256 "e073a7832dd233919f539d0f8c757c3dabd6a5b3f1c0b5118c71c58a31083629"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5473/magpie-cli-darwin-amd64"
      sha256 "d958d38a3afd77e3ecdded127d5d9b1f49553f0b57fa89a3e05775811e17a369"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5473/magpie-cli-linux-arm64"
      sha256 "4c92ec3b421c271656644b958044569d0f1ee1291d51742c67c6de1794636c4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5473/magpie-cli-linux-amd64"
      sha256 "d30bc7efde02e2aec929a5df29e965e7107d1823107dac1ec04c433e0e432bee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
