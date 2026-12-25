class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7617/magpie-cli-darwin-arm64"
      sha256 "96a73681b8987e99c59a0eb465c6b7c2fc505e18ca66e9279f2b129cb1cb5588"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7617/magpie-cli-darwin-amd64"
      sha256 "8a7c8790ac776394d84ec8f80c32d4d1551ef513c665f670d0e8690757e861cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7617/magpie-cli-linux-arm64"
      sha256 "2861c36122c8d701c74d01b50c2958db587d4723a72c672aeeaa33430e1382de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7617/magpie-cli-linux-amd64"
      sha256 "1901ee6df5492fd96e55cf143a093740c07919715cfa0d755ac62dc465f11447"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
