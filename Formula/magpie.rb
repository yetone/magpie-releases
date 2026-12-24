class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7448/magpie-cli-darwin-arm64"
      sha256 "174d59ab167efea82f375a39bf0845c7e173600703bc10cc52530a63b45f2579"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7448/magpie-cli-darwin-amd64"
      sha256 "183edd104bbf154e6f849cdfd0e53e58ce78197e93dc1c436ca0b0765d82c9cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7448/magpie-cli-linux-arm64"
      sha256 "2187fd4271de7e3638ef3524f7d725e32e73ddf82e41289534780511b0f8194a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7448/magpie-cli-linux-amd64"
      sha256 "3bc7f38905d29b891f5825f2ad98e61de444c5fe112f97d26453811101bebe71"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
