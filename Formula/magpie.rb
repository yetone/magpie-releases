class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6992/magpie-cli-darwin-arm64"
      sha256 "51d038e893dbea85ac7815e146dd9a35a5e2fe2abd814b5a5cef39fb5f6cb79b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6992/magpie-cli-darwin-amd64"
      sha256 "c5dba2a3eb10fc5517cd068058bfc6163efa3b8c9f9679cea2b852ee42a34bac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6992/magpie-cli-linux-arm64"
      sha256 "d3d2d3f24005131bd0686280840b934265460e82c4b5be4fea78203553d176f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6992/magpie-cli-linux-amd64"
      sha256 "23f1c7585d92681cd0bcaee94419128a7b2bb48ee7c12c66d00a45607beedd4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
