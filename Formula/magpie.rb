class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7792/magpie-cli-darwin-arm64"
      sha256 "4784100c6cf43d36f8cfac392a7ef72874237a20e2d284213cb45038aebac36c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7792/magpie-cli-darwin-amd64"
      sha256 "d8056d4dc426727ff8f0d8ef4fc3d074fca074579a89ddc90746d874c757b78f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7792/magpie-cli-linux-arm64"
      sha256 "ae2e9f11d10c9eed30c14a39fc34d4b666360a8dc43d7194cc37b814e42f5446"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7792/magpie-cli-linux-amd64"
      sha256 "4e42b9c3644edc4368d681d8a5db135ffbc31aeb42b8b1204605c0e6d73d1c23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
