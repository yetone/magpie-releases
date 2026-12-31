class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8125/magpie-cli-darwin-arm64"
      sha256 "e3cb8142f87f377248c0905d02143d7f6e914c27d5de3ea36aa96ce7bbbe59cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8125/magpie-cli-darwin-amd64"
      sha256 "01594e7e0151450909d7c251a51fd9ae3554758b01a8093e669c8614c2836a74"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8125/magpie-cli-linux-arm64"
      sha256 "a6a18f9671b89d69895ad05d6dd00588f037b62ac0d7cc91802837fee0fd1e40"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8125/magpie-cli-linux-amd64"
      sha256 "4c1445efa3b53208c87081974d217ac18ebad876722fe898c08602f467ba3c29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
