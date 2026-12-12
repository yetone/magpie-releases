class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6322/magpie-cli-darwin-arm64"
      sha256 "6b3517de66e53818a55b0e29dba455a546b80c629acf76e0fe4bb0abbb5bcd27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6322/magpie-cli-darwin-amd64"
      sha256 "6351ff3fc7664969132dfade5d8399110770ed796e4f3360f8fef8a19ce7f959"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6322/magpie-cli-linux-arm64"
      sha256 "7efe999407b6395b3bf0000efe85728dea3589ac0b4ba7dfe10c31fe12a82dca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6322/magpie-cli-linux-amd64"
      sha256 "061c38b3a886d22d46e5bc2b68b6b7317e3f1d041e958b792dc07e14f06297db"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
