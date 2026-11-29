class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5127/magpie-cli-darwin-arm64"
      sha256 "45a32e4dd932d8689a9c6f4296e8d898d0c25353c2496ec7997a41609fd04282"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5127/magpie-cli-darwin-amd64"
      sha256 "a4dc2aafc6b01bd4d66b4231e8386ee646fb32a2991e3405e6c22a28dca75659"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5127/magpie-cli-linux-arm64"
      sha256 "a766b8a3df4d0f8f6b7adb290f79b043ef56a0ca42fea3b0722c5755a908d63b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5127/magpie-cli-linux-amd64"
      sha256 "272af3ec757a54035b5cbfe4c474f8de1411a945808642557ee37ff5c90a21c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
