class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7466/magpie-cli-darwin-arm64"
      sha256 "d3b67fa48a1c8c1215797ec2ed4e87051ec2125ec2a9dbe497d9e33b86701c3f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7466/magpie-cli-darwin-amd64"
      sha256 "a1e0f43c30dae025fde9c37cce433bd90dd05abec751230dcf6049b9bcb04375"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7466/magpie-cli-linux-arm64"
      sha256 "370457e26cfc4333ec96f6ad25872314430d3fc1b5f9e3ad88d52d1fe9b13eea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7466/magpie-cli-linux-amd64"
      sha256 "c0ba10feff0190f31c73cc682f6bac382ed7213acbd0930b935f544186d0a8b1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
