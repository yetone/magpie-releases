class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6732/magpie-cli-darwin-arm64"
      sha256 "831e204bec62a72d86244bed745c2a0967b0aedafba9550eef567604a756741d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6732/magpie-cli-darwin-amd64"
      sha256 "619ba772776c8a03dc446a9377671f40aa6cd949ea18245e98b2f21e418e486d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6732/magpie-cli-linux-arm64"
      sha256 "93860530b6557056d71ac80cb3d42b9f811ba2968d01bf3368dfd71e186af4b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6732/magpie-cli-linux-amd64"
      sha256 "844998d04cb16a1e95234c8a4aaf9043ccba7e90c3ea07a2c9b2244a681a97f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
