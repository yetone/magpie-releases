class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6925/magpie-cli-darwin-arm64"
      sha256 "4f22740c682735b267c1bc11a3b4a31602fbf21fd2e9678b3cdbc8c7e1ed70e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6925/magpie-cli-darwin-amd64"
      sha256 "6542985bd9520b6baee9fb94137d6d956980633d9774b9e64354c5f3ce2f0300"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6925/magpie-cli-linux-arm64"
      sha256 "13f9dc782031996653ea70eab8d3f05047b4b4f2bffc84fb499b21444e53e060"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6925/magpie-cli-linux-amd64"
      sha256 "bef35903e339914978313dece6a467d590f2dde4bb9693314e3383964bf92059"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
