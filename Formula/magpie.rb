class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7711/magpie-cli-darwin-arm64"
      sha256 "9316571864d95947081ecc9381b0c7c427f0adc49b1a988eae1bcf6c9441db30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7711/magpie-cli-darwin-amd64"
      sha256 "eb7dbe5a6379f9484cf9686c00a6905ed0f2e1ff019325b1a306a803f27ba063"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7711/magpie-cli-linux-arm64"
      sha256 "1f985288d00928d9fa12329f3d1140c0659ac37f5365aacf7974d0dacae37067"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7711/magpie-cli-linux-amd64"
      sha256 "f073a75fe9fefb35d2c9c39a36dcda83a897575a313ef738ae9a9d5dfe397fc3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
