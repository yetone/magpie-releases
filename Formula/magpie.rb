class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6933/magpie-cli-darwin-arm64"
      sha256 "e81e8d100a2ef5b9d997876163bd1ee6cd5b81f783ee0021b975dbccc8353335"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6933/magpie-cli-darwin-amd64"
      sha256 "5ade7ded7cc4cef79e8f4071fb21f5d3e1f0a6f85523c45f0368cfcc193949be"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6933/magpie-cli-linux-arm64"
      sha256 "0264469a15f17dc11bedd150bf8252484408b1dfaf65a612213aa563935063f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6933/magpie-cli-linux-amd64"
      sha256 "1507c4efc35f5f7c04fa839e1910f35f40cad3f6d867b8f409c038b9c2116f8d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
