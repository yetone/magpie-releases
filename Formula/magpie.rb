class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6853/magpie-cli-darwin-arm64"
      sha256 "dfb41dadf28c15218e0be189bfa1928037cab7d70d6a02f6359cca8c157daca8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6853/magpie-cli-darwin-amd64"
      sha256 "d8f7e521febeb80b5dc1d5af93d9ef7f3a5f5c278e68d104cc8c1edbb63b94ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6853/magpie-cli-linux-arm64"
      sha256 "0b61796d38a0411ede2cc662a44c35f95f802bf688741b5f721c8cdd74d1b262"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6853/magpie-cli-linux-amd64"
      sha256 "10e37992348d81190e6139ea8d9d892cd7980c78577db8f8c398c3eb4a999c4f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
