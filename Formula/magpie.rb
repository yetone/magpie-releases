class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7950/magpie-cli-darwin-arm64"
      sha256 "0086a3f7d92b0e926111e50b046944cd1b5bf0e5b53e786a697256b81dcbbab7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7950/magpie-cli-darwin-amd64"
      sha256 "0d0300d5306675ea125be68c17ea929584a16ebeddf7a349c3a9b82784fc824e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7950/magpie-cli-linux-arm64"
      sha256 "b5479c299265a1e8a2e57699a281cc51c36e0d55986ef3393ed65f64574865a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7950/magpie-cli-linux-amd64"
      sha256 "9953c541a96a6e17107f1fcaaf000fe43ac2494e3efb4e2d22bf29c9a8850900"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
