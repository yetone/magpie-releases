class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8278/magpie-cli-darwin-arm64"
      sha256 "44c7026e67cce633fa06eed60ede74a702cc6a5d46600bf814a8aceb954c03e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8278/magpie-cli-darwin-amd64"
      sha256 "b87d5de437b873e0183c52092597479112ec6282380d935be5ad4bbb786f546e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8278/magpie-cli-linux-arm64"
      sha256 "dfc4be24c25ce02d306481c98f1b15c2cd34f3faf75fc80f13b9bf218539c843"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8278/magpie-cli-linux-amd64"
      sha256 "354fc8a8e49ea3fd37a3a0f6de195f521ce5ebd55b5e0d7ecc098e1845e2098f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
