class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6144/magpie-cli-darwin-arm64"
      sha256 "c22bd5af51bcd6e2d35b3b11fd17b5fb4dfea3df9e9fc38d4c1bfc96ccb47146"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6144/magpie-cli-darwin-amd64"
      sha256 "8bfca4e6a52a22b3ff357861debe3074c61deefd4764ff80978e589da6122f26"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6144/magpie-cli-linux-arm64"
      sha256 "9a360c0aedc6d2a2b0a6a2e3faa017fae0bf90ce1053765618acc791f3e58205"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6144/magpie-cli-linux-amd64"
      sha256 "0dc6156d502466709da0eca2efb6314a196fed1fdae59da30c7c6b1bf3319eb8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
