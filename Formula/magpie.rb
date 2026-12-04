class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5569/magpie-cli-darwin-arm64"
      sha256 "ed834c2cff8b0b6948c07029d372b0d3261c1381c325494a459c3a70cfa7d8c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5569/magpie-cli-darwin-amd64"
      sha256 "e2158e0ba40cbe3e9eee6008a6bc01cb2da93e172f8ddf5a1231ec8f40a23493"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5569/magpie-cli-linux-arm64"
      sha256 "a899843fe4780c0db5e07367f62034b35d859cd87699db9f51776eb7e360967f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5569/magpie-cli-linux-amd64"
      sha256 "47c0146af8073abba93796c98ae7856c74c36f504d2729b3c8517a790283d4b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
