class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6248/magpie-cli-darwin-arm64"
      sha256 "3c366e8b2a31a826d99ddcdd74156d18aaf51a678be3ffddd70e42881f806696"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6248/magpie-cli-darwin-amd64"
      sha256 "9f9e6bcc47c56d4ac1344573447eba65539ad3ccc03fe3f0505ddc104a014dd2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6248/magpie-cli-linux-arm64"
      sha256 "086ebf41b8416d5723060d79e4ffa76e1d8646e261aa5a551264aeaeea356033"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6248/magpie-cli-linux-amd64"
      sha256 "be07fe17e40f92e5e7dee6cbe21c3e1d4432b9e02d0a3d1e64c4bb776f2e5e0e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
