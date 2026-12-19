class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6741/magpie-cli-darwin-arm64"
      sha256 "bdc59cf5530dc51de0446785bc662d048d004387c302f7e569df4f4cfaa8365b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6741/magpie-cli-darwin-amd64"
      sha256 "785ee0c447b487b4df4639305f5911725c6f37b450115406796360c29721022a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6741/magpie-cli-linux-arm64"
      sha256 "26e251661da0e0c4918b9c9d5bd9ea285c4aa8614622fa0a7ea3d752b57f42ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6741/magpie-cli-linux-amd64"
      sha256 "41339b4bf3ee257ac761dfe487e475ea6a8627c1fe20a2114ea623829fff5a7c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
