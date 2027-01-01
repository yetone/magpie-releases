class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8228/magpie-cli-darwin-arm64"
      sha256 "0d49bae5d1c3ec6f0fb95add8f5c81fd251999d2ae937ae78fe7d0e0dba66d4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8228/magpie-cli-darwin-amd64"
      sha256 "abe3cf1aee5c43142a15fee25c53645f351ba5efa19487fda254be82642b376c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8228/magpie-cli-linux-arm64"
      sha256 "2f828518a6bccfa7392e1a34074339fbe41660102a8cd19d81a4b6f5d065009f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8228/magpie-cli-linux-amd64"
      sha256 "51a948718990e66ebb3cd88fbdbed2a785720c9e78dd901222e889e687cf884d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
