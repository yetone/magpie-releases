class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5720/magpie-cli-darwin-arm64"
      sha256 "c8d87cc7773a4ddc165530b79e4caafac10cbe00873bf882a23b8979be90e1da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5720/magpie-cli-darwin-amd64"
      sha256 "b8c23d5a95afaea820607b24fb0e84c1a6a975669d0bc1dcf475f0c59dd99349"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5720/magpie-cli-linux-arm64"
      sha256 "41c8c736e4b334680752829bd88a933a2325771d08965649148d02a9f8bb6186"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5720/magpie-cli-linux-amd64"
      sha256 "fac651b74557d2692181633bc4596e29a885a91e443ca6351a36df3ef8c01ce2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
