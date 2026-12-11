class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6174/magpie-cli-darwin-arm64"
      sha256 "bca3e66ed272d4a6258dd4bc4926d94650368822f62bbf0d47dbfe2bcd21e802"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6174/magpie-cli-darwin-amd64"
      sha256 "25e176f2410133cc97e94b8d85ffd9dc57c11aa7ae6321f6cdd6b0f197a0097f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6174/magpie-cli-linux-arm64"
      sha256 "77a867274e58dd4038136d93f214a1a98b9c5a32cf709d7fc997d6b4aaf8eb1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6174/magpie-cli-linux-amd64"
      sha256 "ab8635411e773c4f4e805bb1774ff8f4905f5a6f625c84cea31dd3e3f291dae9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
