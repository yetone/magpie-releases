class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5466/magpie-cli-darwin-arm64"
      sha256 "c4176f6763502e5e000a8ec2e37963863a74c613f017a98c55f67845c8b6ffe5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5466/magpie-cli-darwin-amd64"
      sha256 "89b7517972aa13f792bd588f3f57597af00a298cf8126cab6e0421f5cae0c137"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5466/magpie-cli-linux-arm64"
      sha256 "e7037f14c267f94c87ced0a0b07e0167cba4140b3c9ca9a0af689d2d09a1137f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5466/magpie-cli-linux-amd64"
      sha256 "306669328359519717caf1354bb6a5adf12b4f6029d7059689a2fea806174173"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
