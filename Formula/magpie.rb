class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5262/magpie-cli-darwin-arm64"
      sha256 "5d5546dda5973c1998a3f349c26b299e13ae7e6e67553e6008f53af2cc08d92b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5262/magpie-cli-darwin-amd64"
      sha256 "bacfd964a14937fcdae2d896933c87feb67d680d838bde1293d250b66a65792a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5262/magpie-cli-linux-arm64"
      sha256 "ccfc4b9e5cb496d393ec7ccf8e152f34e2198f63cc80cc85af471f97d9b73745"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5262/magpie-cli-linux-amd64"
      sha256 "1f03f7c28620941980fe9d10d4a89fc5aa567976c2856a8e35ff72857b6558be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
