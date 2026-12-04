class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5589/magpie-cli-darwin-arm64"
      sha256 "2d10ffe24d13a2ba80018c226132e01a9dd46da731bd034167d259331c4c35dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5589/magpie-cli-darwin-amd64"
      sha256 "9883559f48e3da1ffc3c8f46f29281a551b064ad7600774d0ef07ddef19ac020"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5589/magpie-cli-linux-arm64"
      sha256 "6df67e328869c947e91cf6e52577359097bac5c663d0dbe98a5d2beb023eefa4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5589/magpie-cli-linux-amd64"
      sha256 "a3a92d05438c3c3f2c26312f3003c77477c86d6bd2bd7a142e53ae952a3b89d9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
