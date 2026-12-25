class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7697/magpie-cli-darwin-arm64"
      sha256 "016b335abe11ed25eea7aba62bcdcd6c39e8d45db07a9885d1b761b540c87972"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7697/magpie-cli-darwin-amd64"
      sha256 "04d2f3acbe1890093a45f5e1e1f79a56ae0af26096ca96bf79de03ac656c5e95"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7697/magpie-cli-linux-arm64"
      sha256 "da1948ca986be2457b6f81fba06a25c3042e9861cc40195d08eafc0fb41c7a92"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7697/magpie-cli-linux-amd64"
      sha256 "c5c6bf7acf8fa4adb39f94a395efc13398505a8e4c8438b8d0162e13d45a078b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
