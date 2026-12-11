class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6213/magpie-cli-darwin-arm64"
      sha256 "c7f68d190366c49350a0142726a19fc772d565e9dbf3e305521bf21af648e605"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6213/magpie-cli-darwin-amd64"
      sha256 "5ee9df272163fdce2d30f144036b5f14cd44521051f3fc29d6afd2c863c3d814"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6213/magpie-cli-linux-arm64"
      sha256 "c420f0b8bbac654fadd1d1aad55082f3a1c77ae6d27995316bb362a94f0afa6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6213/magpie-cli-linux-amd64"
      sha256 "31e7e882272be85fbfe03f7d09b5a19a144f08bd525cc9e487cada22df27909d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
