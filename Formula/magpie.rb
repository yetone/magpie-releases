class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5094/magpie-cli-darwin-arm64"
      sha256 "6be2ba4dd8381b3a77a1e3dafa7599924f0baef1281dc765730786eb6c58d430"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5094/magpie-cli-darwin-amd64"
      sha256 "75184b29f0b15092409962b8e5caf207d76f901d08e70b26784eccf190e517c6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5094/magpie-cli-linux-arm64"
      sha256 "b2de91881c2484016f6605ab1669a2e622b021a4f9f0ebb8dfc12b6675050079"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5094/magpie-cli-linux-amd64"
      sha256 "2580ebb343b0c309e3a61cd3fc04d7b6645422bd59b2f586dd56ff4c34f374fd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
