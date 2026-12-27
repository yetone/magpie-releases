class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7863/magpie-cli-darwin-arm64"
      sha256 "b2948cd1a8109f8c46b579a355ea0ffd782d506f3d62e9b9783b903f145c9e4b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7863/magpie-cli-darwin-amd64"
      sha256 "afe6f4702c0d1cdb3b46663cc8539e84cceee3c6e08c6511da3f2a889083d59a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7863/magpie-cli-linux-arm64"
      sha256 "7e8c6a904098bb19ffc64a0f1aa591df53e4f7a90f55c0a2fe7ea86672739d60"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7863/magpie-cli-linux-amd64"
      sha256 "a0ce9cdac23f6d4f1928e2dbf899a490d88da263fa37d1eaeae355777da86e46"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
