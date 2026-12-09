class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6008/magpie-cli-darwin-arm64"
      sha256 "92246d75b69986d3e98545d94b082be656abe2c027caa442064cc78b91eccdbe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6008/magpie-cli-darwin-amd64"
      sha256 "ed55dc5aec80dd7a3fe79d6d0a1cf4a49bf435a29edb80b0ae4174097abde319"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6008/magpie-cli-linux-arm64"
      sha256 "9916889f3c61b2087692fcb4c6907513ccc44fe0bf218aec1d2d1afc9abd1363"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6008/magpie-cli-linux-amd64"
      sha256 "35a8ccb85d3dc5c96e5137f934bbe4aba2100a372b3b26dcaf88c38e0664da65"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
