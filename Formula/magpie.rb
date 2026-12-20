class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6850/magpie-cli-darwin-arm64"
      sha256 "e59c7f46e635c68b1cddf12df904b2e305fbf2577df834aaa90a2da10d3e19a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6850/magpie-cli-darwin-amd64"
      sha256 "d28e4aa847eeabe961c8c0b956e02527752befc84c7c217466cfa3846100c9ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6850/magpie-cli-linux-arm64"
      sha256 "c27182cd5b2b23cc4eefebdb3096156957d47f0e7d5a4d98154340fada2d42d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6850/magpie-cli-linux-amd64"
      sha256 "bcbd91d7c8cefb46f9ab60e1e5b7298c714c37f38c2ab3e614de005988acfc1f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
