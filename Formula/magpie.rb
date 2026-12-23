class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7266/magpie-cli-darwin-arm64"
      sha256 "9127560eebd8b6ec34d7a2417452751e91db24649358153f98e818632fa475a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7266/magpie-cli-darwin-amd64"
      sha256 "75bd17cc7c2374edaac84161aa020064d8995cbbe679ad7abf8f722941eb609a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7266/magpie-cli-linux-arm64"
      sha256 "c6dceb730c44138ccc9c0fab91b1a2f1669136b607b96b23c827e3898549e9bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7266/magpie-cli-linux-amd64"
      sha256 "efbcda6be3837035c36fbe09e9bb9012240140ddab97a406211a7a96aa3970f7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
