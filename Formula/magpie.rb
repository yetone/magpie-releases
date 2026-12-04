class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5671/magpie-cli-darwin-arm64"
      sha256 "1969399a2591ab6bf95860aa8002519d715633424f4b18e236e50649b0b2b618"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5671/magpie-cli-darwin-amd64"
      sha256 "73663e92ae9a7a7d58266475ea76d9f45572cb238e84002261430feb58a4caa4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5671/magpie-cli-linux-arm64"
      sha256 "aba3d74895506cd11599815859627944172ba66b02e1f4f540a15a44acf7a06c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5671/magpie-cli-linux-amd64"
      sha256 "a178b18326f97f0fc1c4191e471b5e3587e71a84778a1296f29803263371a36b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
