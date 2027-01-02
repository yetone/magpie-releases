class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8249/magpie-cli-darwin-arm64"
      sha256 "5daee8df7a42c8c8a8a6d6d5bdc7e2e7ea512a537ded0a241bf8ed66199ff67b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8249/magpie-cli-darwin-amd64"
      sha256 "fea48701db12aafbcf931342736656be2e3ddb8942b7a8feb08d45ffd4965c01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8249/magpie-cli-linux-arm64"
      sha256 "3c183089a1d15f320de92bf995be153d8d8edbb10636793ede508774e70192f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8249/magpie-cli-linux-amd64"
      sha256 "b4c520893e845285e1d4925097beaa7d35102d8e0a702d1cc9339b7e9550b1d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
