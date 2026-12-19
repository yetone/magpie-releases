class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6846/magpie-cli-darwin-arm64"
      sha256 "9b498c160b7190f22f8843eec65fc9a9754412ab577d177f304858adddc92940"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6846/magpie-cli-darwin-amd64"
      sha256 "2e81a60c3b8ac4605f7b89bd4c7c3e8608725209eaf3b649f2fe7c5e032273a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6846/magpie-cli-linux-arm64"
      sha256 "9c4f8a160451b58c9b26a9f8f718cfb1260d433c3520811eb512b7a8df0a695b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6846/magpie-cli-linux-amd64"
      sha256 "15cfc39fc06020cc213572833d82351bfbee3cdb55ef25153a5299ce3b541acb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
