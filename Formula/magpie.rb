class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5903/magpie-cli-darwin-arm64"
      sha256 "f182e400a6584b3f7f4b4d8cb4b8183e9ae733990d0c8e05364fd9aa2d4b3359"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5903/magpie-cli-darwin-amd64"
      sha256 "8ef06419ff674ea4025215fdf11a2c841e043c316dff2920e5719c990893cbd3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5903/magpie-cli-linux-arm64"
      sha256 "69654ba172ae6ade35560ca85f4052dd1bccb600237edf16741f601dafb944b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5903/magpie-cli-linux-amd64"
      sha256 "a67cbb11584a2b8dabaf73d863103411e8c4022f161a69f944423a353bb669fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
