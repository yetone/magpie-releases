class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5550/magpie-cli-darwin-arm64"
      sha256 "ec2d5b859d4d7fbc0510ef3b297b8b5b0236df47c75a1b299aa4d7d588b2b72a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5550/magpie-cli-darwin-amd64"
      sha256 "a6d93ac2cc4cce02fbcf1de440f4e83bcb364a6161c5d4ef4231afd6e856c306"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5550/magpie-cli-linux-arm64"
      sha256 "f65b473e43be4b5604d6eb7a65320f47355108b73946d9699461f898e894f639"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5550/magpie-cli-linux-amd64"
      sha256 "c61cebbf7d12e92892e5e44c3752f211e9a0978be6acee8235d3b113f421bd3e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
