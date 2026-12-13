class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6362/magpie-cli-darwin-arm64"
      sha256 "952ddbfa4ef1e31f7cde6fe9a4c856fe0c2a8494097715920b71fd311d2cc75d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6362/magpie-cli-darwin-amd64"
      sha256 "f427c508bd82a1add0eab96e3a66f380be938662805800fb477de2861da2ede7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6362/magpie-cli-linux-arm64"
      sha256 "9a3504f2a744fc153e873e4808d02459291d2f04e353805b8ad152a5d144ff39"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6362/magpie-cli-linux-amd64"
      sha256 "314eec9a3037c459aad08f9a39708406dc2f1ed0fc5f50248a353edf17c9dd55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
