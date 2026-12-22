class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7072/magpie-cli-darwin-arm64"
      sha256 "a79f032577c8d31184cd45f12181f321aea8f4c21b098725eb120023f1ead11a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7072/magpie-cli-darwin-amd64"
      sha256 "42091777d93edcd61e24d1423470141f37d8c3bddbdf15a477547759bb00b8a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7072/magpie-cli-linux-arm64"
      sha256 "ac5a972aa960ba9deb5eeca43a99dd5e84588625ff2d2f68cc007fb3ab6de1c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7072/magpie-cli-linux-amd64"
      sha256 "45d6438ff749b8b54620990ed4f0ba893bb2a7a2644321f56c511f5f2288b447"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
