class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8054/magpie-cli-darwin-arm64"
      sha256 "257568c3f72cfc6d7f21c622e25aedba0e38bfd681faa04e6eb366b34a88c88f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8054/magpie-cli-darwin-amd64"
      sha256 "f005d2d2b460bd786b197ce03666fcfdbf3796526e436088156032439616fab1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8054/magpie-cli-linux-arm64"
      sha256 "2bb90ed9096b779eb04a03b282287b7885d89e46d153499878e7e47ecd55d89d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8054/magpie-cli-linux-amd64"
      sha256 "725e6452898d18527e036be392eac8e1f397943417c62c75301b21bd9ec3cf50"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
