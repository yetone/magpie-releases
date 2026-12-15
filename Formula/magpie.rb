class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6564/magpie-cli-darwin-arm64"
      sha256 "872a396dd70d5e8c5c58e0a0baf2acb6099e00bed0a276b84f72d298044904d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6564/magpie-cli-darwin-amd64"
      sha256 "e1adb6bb6b57ac77f643415657bd51830f2004155c0e903bbdc0f2e3164a5a38"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6564/magpie-cli-linux-arm64"
      sha256 "6b2f32c44cb2958f8b7265cac07c48ded5b0dcc6d45eddf429c4421a161621e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6564/magpie-cli-linux-amd64"
      sha256 "e449753747053208bba08cccbe13cfafb93c919c0af8f59e5ed7a09326c083ea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
