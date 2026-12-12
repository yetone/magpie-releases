class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6284/magpie-cli-darwin-arm64"
      sha256 "acce78f5644a8f00a684d06b3304ad9929aa810239807bb6aba7f03d99b05832"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6284/magpie-cli-darwin-amd64"
      sha256 "b8309ed2fb3c9d741d549f79313fb97585279e64f3852ad68b9548eecdc1e823"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6284/magpie-cli-linux-arm64"
      sha256 "be92e9ecd3a6326abbffd0fbd64bfef315dca0b9169be4a3aa39aefd7e335b60"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6284/magpie-cli-linux-amd64"
      sha256 "a0fcb1b51ed86a43eeaf82d90174b9f1620afc50333ce8b803053ee41d9ef6dc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
