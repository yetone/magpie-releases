class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6975/magpie-cli-darwin-arm64"
      sha256 "e3b08afbf6e0317275f42c180f7a3686a5d5881b07e096cb3329caaf87220835"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6975/magpie-cli-darwin-amd64"
      sha256 "958e90532877e2e579c19e5220a9a392439ea73a125f771c2c3df5c68b33bf4f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6975/magpie-cli-linux-arm64"
      sha256 "57f3cd172f92a31bd5b31aecb65c25e65527b58016c02467fe7ec956f3bf8c1d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6975/magpie-cli-linux-amd64"
      sha256 "1b371f372faaebf171a46aebc1377a6c2d0886f163f65e8054193eda05101ab3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
