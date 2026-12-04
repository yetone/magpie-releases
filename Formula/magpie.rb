class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5570/magpie-cli-darwin-arm64"
      sha256 "f928b056acd49ec3c0b6423341d7dd76ae7d121075648bdfd17cf983789b1c95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5570/magpie-cli-darwin-amd64"
      sha256 "755975272522841905e2a9fa796aa8c1ec2d47957165b29079eb0019a5c83aad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5570/magpie-cli-linux-arm64"
      sha256 "969a4c1ef9f56c767bd3e59c02fda5da23c57c9f15de428d5f912c0e07c22228"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5570/magpie-cli-linux-amd64"
      sha256 "4d9e28356e2a119d76afb64b2942acd57bbedbbd8852550c225e4351ce14979d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
