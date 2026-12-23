class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7150/magpie-cli-darwin-arm64"
      sha256 "945695b9d6c15ee1d5bfa774f468d0a2b830efd0a174c535096b2d21325b29a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7150/magpie-cli-darwin-amd64"
      sha256 "4b588ccceb9f7834f975220171128834962d3fe29c890b8ffb4286eef366f751"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7150/magpie-cli-linux-arm64"
      sha256 "a851ce444c001f8acc52130089d908040f13e75a86853218b6798a5c0f2130c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7150/magpie-cli-linux-amd64"
      sha256 "723e58524a07940dd81bf81219ceee0ab396030a8a75bdb25e241f8209a30f7c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
