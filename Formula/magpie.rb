class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6964/magpie-cli-darwin-arm64"
      sha256 "956434b96e1a6ab8e82f032741e9e3763166472d006e2ddaabd00a836efc55cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6964/magpie-cli-darwin-amd64"
      sha256 "62fe458bf321cd1a987c8b62561e99ad83f1ad66fcf801124a5a49773599b215"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6964/magpie-cli-linux-arm64"
      sha256 "3dc49c0db9e233fbfe911c3073fb7b22baecce40c0f1665fc2c4adfb7ed081e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6964/magpie-cli-linux-amd64"
      sha256 "095bce917c08538b02f45dac690a1d72536f8631a925b433ea6409b6ceaa5deb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
