class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7569/magpie-cli-darwin-arm64"
      sha256 "7ac93321273101ebe6c7cdcc633347a4dce76032386764af1db604a45cf9695f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7569/magpie-cli-darwin-amd64"
      sha256 "982f3957bfda2326d1e87047472fee45df86ee0aaf358ce1a6a11272fa103a39"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7569/magpie-cli-linux-arm64"
      sha256 "ccb1b20d9798a0b2e40c63e5fed23be4f6f93d44f57a51586d246fa1b8e5d680"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7569/magpie-cli-linux-amd64"
      sha256 "161f3a150240acdfb4fbdd0ecb8d4c2fc413888c24eef19fbccfdc791e592404"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
