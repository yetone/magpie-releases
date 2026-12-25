class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7655/magpie-cli-darwin-arm64"
      sha256 "fffdcbd1736c9d8d4f8169bc7489f206e127f91c5186358cfb51a190743e5bb9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7655/magpie-cli-darwin-amd64"
      sha256 "64aae3472eff4ef8c666fe1336124d728eba18bf0fe5d0133ed7613f0c414f9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7655/magpie-cli-linux-arm64"
      sha256 "612534ea1f7eb06acf0fb1f8cf854a9fcfb5d2e4a9b819674eb54e1c020bb575"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7655/magpie-cli-linux-amd64"
      sha256 "b2eaa4da2bff45de6528da0930d506804af015b7c26ea17e7ffc7868db70864e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
