class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7868/magpie-cli-darwin-arm64"
      sha256 "a13496cc216e946e632c430f9a6e2ad3b21d59aac2ee2b193d888101e8f7462c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7868/magpie-cli-darwin-amd64"
      sha256 "5a626c15108d605a993a57bbfd5d3ea086491c8c77cc4639b76ac08e003fd2e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7868/magpie-cli-linux-arm64"
      sha256 "20a6a7f91eadefa56a6d9c060c3cfdd5de1c8270801bc86db5714e0fb7c5abb3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7868/magpie-cli-linux-amd64"
      sha256 "70c49ea6f1c4b24c889e2963d7c123357571524446295671564afb9e804f1bf3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
