class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5666/magpie-cli-darwin-arm64"
      sha256 "a47146cbc2250858cadc9d7c4dca1fe49e20d349483c225d870d2f6bba9f1e45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5666/magpie-cli-darwin-amd64"
      sha256 "35bea9b6cecc5010228e1d0a93c01d7a09ae676c007b1f119d1062a62774fc0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5666/magpie-cli-linux-arm64"
      sha256 "c31c64037a24e2bcd883e1082c68b713ef239da8c741131b5dc052cbfaadaded"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5666/magpie-cli-linux-amd64"
      sha256 "e4a43da5aee7aef374f397e7b767d9c7077ab5633367b83cb67b4581fb36a89c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
