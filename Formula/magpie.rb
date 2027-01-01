class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8194/magpie-cli-darwin-arm64"
      sha256 "e1006dc023dd10498aec123a03b9de89d63afecfdf5b63773dd6c412eb085087"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8194/magpie-cli-darwin-amd64"
      sha256 "889a1339a3f1158118806ca3ff99d877f720e08386ed829b5875715e0c178480"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8194/magpie-cli-linux-arm64"
      sha256 "87a46f370e6e8821976920fabb065a5a5eb459b9ee1db07e847bc0f5607ebdcb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8194/magpie-cli-linux-amd64"
      sha256 "a5d3f6cc3f30b0f082d333a17e0c45e06e23181bb8162fd5e01ad6d8e67fdc31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
