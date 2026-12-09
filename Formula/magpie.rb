class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6034/magpie-cli-darwin-arm64"
      sha256 "f2c899f898463f3d36af825e8a8d418a363ef09bbca2726a64e332ba60322347"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6034/magpie-cli-darwin-amd64"
      sha256 "4fe81141ae3cb443fa8901e527fa32453403bc50d05fb0947f2f99eb733601ed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6034/magpie-cli-linux-arm64"
      sha256 "b810259b9a29cd78eb8ad4ef3d58f1d584111c0960a86c5037e3dcf208322f45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6034/magpie-cli-linux-amd64"
      sha256 "5697750750d41c1af7f216759128b85d615d4cb67d2d9d843f41e9576ce777ed"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
