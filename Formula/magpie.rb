class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7842/magpie-cli-darwin-arm64"
      sha256 "fada0f3a43a37f9f000b9944d4ce51fa73f0a5697eee83137d093db19e6e3aa5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7842/magpie-cli-darwin-amd64"
      sha256 "6d048c7cc61af3d43eee5d8d8dcee76bf8cbcb091769a133c1c4205d4cdea40a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7842/magpie-cli-linux-arm64"
      sha256 "4047e012d3a6b3be9ea96fe338d8d60a9f81fd7ce9b64ccf3c2d2a96eaff7c6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7842/magpie-cli-linux-amd64"
      sha256 "f69b8f01c2542ef11cb1666c89adacfc8bf827d61a5b98386a5075bbe1c5be91"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
