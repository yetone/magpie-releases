class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6769/magpie-cli-darwin-arm64"
      sha256 "6cecb896de16fb603193d37f4cb913389211196441707ff1de65b1bf9c01b77d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6769/magpie-cli-darwin-amd64"
      sha256 "cc4a74e37fa3f8f259e6bbe9a53dfe2e2bc288ae34842c8f097b0d9195ab5c27"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6769/magpie-cli-linux-arm64"
      sha256 "badb2638bc3540623bbbfc4e5409b85351c4f9f4c40626c4f409f76d98f281ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6769/magpie-cli-linux-amd64"
      sha256 "34d2da404ad1f774f7b91daceafee48fbbd25b5f486e33f8c0681aa0548d7d91"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
