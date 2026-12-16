class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6632/magpie-cli-darwin-arm64"
      sha256 "be979941c7e65efa644bfb58eb9344195a3a07650de73bf37fa13518cf383630"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6632/magpie-cli-darwin-amd64"
      sha256 "7286ab97502d2ef1c102c96fefd819320958f9d5cd6e785323651092127bac50"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6632/magpie-cli-linux-arm64"
      sha256 "dd1634073e4e2c254e39a14467f5e9ecf0d60fac968d91ae7acf4877bd82896a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6632/magpie-cli-linux-amd64"
      sha256 "43f2fb42a4e7bd395dcc5494a1050326f810b71b1be2ad2543af26c1c5bd1902"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
