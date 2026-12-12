class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6327/magpie-cli-darwin-arm64"
      sha256 "083540f2294a7b130407dba28e141b07e0fc41bdf29b332949b60b21ad9f778d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6327/magpie-cli-darwin-amd64"
      sha256 "7beca0242e992d919e71b961d780d587096d55c42496ac37c449a95cf66e79a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6327/magpie-cli-linux-arm64"
      sha256 "019178d59f00f1d22a9f6412a042639d6d24582febe48c2941a1dfb75342ffcc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6327/magpie-cli-linux-amd64"
      sha256 "f529b67af1d6ffaf69b486741ab052b56384cf7894da4013afa40dcc57fc6774"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
