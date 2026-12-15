class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6576/magpie-cli-darwin-arm64"
      sha256 "94bb78cf5a00924780d6f910ab7a5bf60f059f50b7a31756b743e3f365b19fef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6576/magpie-cli-darwin-amd64"
      sha256 "3f9bd16d8d01c0a5a99e97683c9b19aed02e9779f95067c4ec0a19fcd631297a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6576/magpie-cli-linux-arm64"
      sha256 "4b26805b4bda79f1042fc1e1f35c97b7dd9b41f9316bb5a9cf648ce08c9721d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6576/magpie-cli-linux-amd64"
      sha256 "08919b10957bf6350601b5e7725f3adc3e04f9f826f6d196ff62121b9245bfa6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
