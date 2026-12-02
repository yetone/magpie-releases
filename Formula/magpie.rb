class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5426/magpie-cli-darwin-arm64"
      sha256 "578b834f286247e3e6bdd3f421ee3f2e29b687735cb1638f7705cd6b837daab0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5426/magpie-cli-darwin-amd64"
      sha256 "fd8147cc464582eb271fb91c2dbf360a17495f73ee4371a65bf007925f2d4a9b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5426/magpie-cli-linux-arm64"
      sha256 "3947413dc074b6595318d8e2755c1f434376ce40a60491ec355bd198477b256c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5426/magpie-cli-linux-amd64"
      sha256 "0bf3da74f33d906820c73f2e1b2f4d07ca9c2f7282aa2e2eb8922e9a7179dd4a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
