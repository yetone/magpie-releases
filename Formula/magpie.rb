class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5374/magpie-cli-darwin-arm64"
      sha256 "af6b7c31b8d007af9931d0b6251d325e8732a731a999970a843dbb3c25655c98"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5374/magpie-cli-darwin-amd64"
      sha256 "fee3a96712b5d2da197f1a9595f90147e9edc1e19daaa0d7047bce0c1b879538"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5374/magpie-cli-linux-arm64"
      sha256 "379a498c44392ab78c27e5cf09388735f29f313a188122045e3af55583a5e3d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5374/magpie-cli-linux-amd64"
      sha256 "1616ff807afad3571452057ec91f27a16fa3a217784303823b217bb7510092ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
