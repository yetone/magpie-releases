class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6049/magpie-cli-darwin-arm64"
      sha256 "ebd982bebf7b65f1743925deafd8980640e6531c334d94e59aa9cfd84b756254"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6049/magpie-cli-darwin-amd64"
      sha256 "9670c26539662742919c00ab189ad312c4667a36967a648c842507694d13edf0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6049/magpie-cli-linux-arm64"
      sha256 "1ae5528a8c9df667c688785c5f5bfa7cacb89da441a44e4ef8db50d2b8c85aaf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6049/magpie-cli-linux-amd64"
      sha256 "fb975d947fd521acc5059ce34a15331ddbaf761e95c89be92b59aa3ee0184429"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
