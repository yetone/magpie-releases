class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6755/magpie-cli-darwin-arm64"
      sha256 "0645555143183114f3f1ebd1d848a973ce3f856a63f6bf2e8a1661d1850de968"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6755/magpie-cli-darwin-amd64"
      sha256 "b29b0ef1c1ccbcf6b0012bfb1390da1fce9bd8d6d03c6c09666cb9d89474c3e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6755/magpie-cli-linux-arm64"
      sha256 "e9a9b2cb81827b5e18d424bfac17485bb8f8106fed03870267a9c5469c1aa62b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6755/magpie-cli-linux-amd64"
      sha256 "99174098f385cdf4bab4ece812e76aa0fee64702a6e9e38795049edc4ee1473e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
