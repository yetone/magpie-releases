class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7854/magpie-cli-darwin-arm64"
      sha256 "9b090225a862d44a0a832db772b041910b4cf0d7c996ebd196f7dd3857240a03"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7854/magpie-cli-darwin-amd64"
      sha256 "a3f9b026582fa8f4ac1b4244270d36be817a9cd9cb25d8d4d14983e8ac180412"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7854/magpie-cli-linux-arm64"
      sha256 "ff470b89f4370849fec25ff7230f41fd5589b2c51526591670c23a1ae4e2ec4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7854/magpie-cli-linux-amd64"
      sha256 "6eeda8555685124f658c22a802fc69586cac999121b13032f2050473018ba590"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
