class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5732/magpie-cli-darwin-arm64"
      sha256 "20b88b5d5c7464f95c580f7f4dbf5b03f94a1e721246c85cde8024b84f569acb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5732/magpie-cli-darwin-amd64"
      sha256 "7ea92a22c0cfad8b3f2e50f2ac1b3c061a08951f680fdc8cf1615e3636daf6c2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5732/magpie-cli-linux-arm64"
      sha256 "59aea0123c920c25e7a39478bf8856e0878eaf628f612e6d1e5d21768c8304ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5732/magpie-cli-linux-amd64"
      sha256 "8f80e9a533fa74b8dd0c96015f9cf5b486be7d34cf129f4d365ac14e7d1c9b3e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
