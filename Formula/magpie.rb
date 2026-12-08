class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5917/magpie-cli-darwin-arm64"
      sha256 "aa67dbd90c1ec88d2a34b648724abd1d80d29799759e1cb74a18a3b345b641f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5917/magpie-cli-darwin-amd64"
      sha256 "025b48eeed773435452dc5e5c5fdc313434b2a5240dcd1c9cc9e39cfdd51dbe7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5917/magpie-cli-linux-arm64"
      sha256 "d0c1e6c9ee65f9eabc8b0b2daa3504c0078b61c1d1144c901834b74e78b614cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5917/magpie-cli-linux-amd64"
      sha256 "bf2ab6037f756f3c63ba9b7da599e2b9cdb1d6883ca7dce4366294e138e53cd9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
