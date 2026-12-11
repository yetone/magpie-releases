class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6231/magpie-cli-darwin-arm64"
      sha256 "219e94c479a29aef6db83f5175882ed18d8af062c2578cd4d2624769ce9e87e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6231/magpie-cli-darwin-amd64"
      sha256 "19b73619f847554456ec005853fc0c01ed3b77bfd03e359169d949873051ab2f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6231/magpie-cli-linux-arm64"
      sha256 "a8488e739466ff4da59595a223c08baf5664865863027edcdb6eb7b5709a2673"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6231/magpie-cli-linux-amd64"
      sha256 "8861ea2d02fec6391cc89214a085044dcb1c8f83d5ada7060f35ab4905995817"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
