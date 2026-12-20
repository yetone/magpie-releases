class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6886/magpie-cli-darwin-arm64"
      sha256 "8aacfd922b8f4167abb9512b2e41222bff251a02eb8c6824ef7d66a0497afa1b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6886/magpie-cli-darwin-amd64"
      sha256 "e44f14e12ac3479db7366bcedb9812ec30caee34535ece5243dc97386f7149b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6886/magpie-cli-linux-arm64"
      sha256 "0223377c75c1496b1c6bec6039f69ce0f4911d00e03fd70b8d356c81474f58a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6886/magpie-cli-linux-amd64"
      sha256 "f9508520543cda83d50569169609961773c8344973ece6be0d03598ef28f5123"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
