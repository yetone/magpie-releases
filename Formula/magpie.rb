class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7291/magpie-cli-darwin-arm64"
      sha256 "9a4f26c8526062ccda97c5b079323702e5e5420aab21ae2941ba7fb80670daf0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7291/magpie-cli-darwin-amd64"
      sha256 "e4d5d1b28a22b78d5e9d4e7330a0fe1a809053452efaf81f8ac8a77b9c25f618"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7291/magpie-cli-linux-arm64"
      sha256 "506019a61ab542d39fab313048c3127c78369f1a128cf2235293a9472ad2aa04"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7291/magpie-cli-linux-amd64"
      sha256 "2df425fb6a98f7b1ae1f6733109bbe7c46d82f48b8d23a39b297f5cc0959be27"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
