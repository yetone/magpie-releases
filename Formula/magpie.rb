class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8071/magpie-cli-darwin-arm64"
      sha256 "6467ef1b41ea8cd075f0e2e0ea2c3f1183e755ef407989939ea66a6f3d7be750"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8071/magpie-cli-darwin-amd64"
      sha256 "e7a85c67f3d71959e620e1c61afb76fabde9d1f5cf33c6553fbf9f99230bd455"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8071/magpie-cli-linux-arm64"
      sha256 "c8f11d0d0f656af84483088c021b2b8e9af9472ef56c2f8d85a0200f9c86e1bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8071/magpie-cli-linux-amd64"
      sha256 "52135ac49248e5907a821f91e50e06cb35fdc737ac8340efd112438d3ec3e594"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
