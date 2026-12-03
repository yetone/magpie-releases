class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5489/magpie-cli-darwin-arm64"
      sha256 "7d2541a82347b8e9bf9bd1efe0f6016fbd8feae7ab54c427d402fee965a615d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5489/magpie-cli-darwin-amd64"
      sha256 "3ad1a09940f075772dd63e99eecadc0653ced68e9dfb71556d764840dba3917a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5489/magpie-cli-linux-arm64"
      sha256 "b2568988cf8ea66ff1b059e65ff77596a30c7c6c95da4ba936889706c6d49733"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5489/magpie-cli-linux-amd64"
      sha256 "8b8f80e310e0537672e4f8da7bbef8978f8e8dfa7e4419bd40e72316d4c15458"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
