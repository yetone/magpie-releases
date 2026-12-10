class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6133/magpie-cli-darwin-arm64"
      sha256 "bc98d826614e8d58b971b6ca7dae2b1d3ffd6454d92deacd68fb8190e3a0c380"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6133/magpie-cli-darwin-amd64"
      sha256 "3a1467e347d6edd6a4cdf1d09a0fedbb156df0bde2e21d508180567035be5471"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6133/magpie-cli-linux-arm64"
      sha256 "4e731626d85ebbc359e02f1c028fe29b4a2b7ba1ac56c48b80fbc90c46f4a854"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6133/magpie-cli-linux-amd64"
      sha256 "4fe1e47f945542a2b4b8115eeda6dd430b8d82a7263e79593654a98fe9489212"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
