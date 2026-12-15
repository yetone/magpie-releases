class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6498/magpie-cli-darwin-arm64"
      sha256 "225b1ecff53d60801ba2b0912aaf7cb56908ece565e8f2322f7e4e8e2683e5cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6498/magpie-cli-darwin-amd64"
      sha256 "44aed2a4a1fdb655386d4dcb17c8dab7a0bcf7c40d7f7e6ac36973954229caeb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6498/magpie-cli-linux-arm64"
      sha256 "01e651fee160c9fbbe3f378098d2d7047ceca4857dc5c4d82ea64237b9dc6912"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6498/magpie-cli-linux-amd64"
      sha256 "3645849565a6ddb270ed3ec8ab545ad10da0ad8f1f17585fa578d11c8a02dc63"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
