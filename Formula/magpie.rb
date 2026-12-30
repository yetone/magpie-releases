class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8039/magpie-cli-darwin-arm64"
      sha256 "9cc1318c642d55c5a7dc2445f7e1be371f07de7fb53c72071ce41e88ef93d0d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8039/magpie-cli-darwin-amd64"
      sha256 "5e043225b7806cb8b67d436365718f0a44739e5a3754029a1e5e033065e53d69"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8039/magpie-cli-linux-arm64"
      sha256 "d9e8d0998518dc1b252bbaa4ac843f4423baf2aeb05cd3b84ebcdbcc470b4681"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8039/magpie-cli-linux-amd64"
      sha256 "24ef8bd8dcc1876404ee71f9bde00829464b1a9caea607e3fb7fe823ba823ee7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
