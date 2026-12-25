class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7571/magpie-cli-darwin-arm64"
      sha256 "523fa6d08591a07545aa68b30f686c764a068923a0bede7f2af480ad99d69266"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7571/magpie-cli-darwin-amd64"
      sha256 "dec80916c0ceaac1b0e9a9174e33d5d62949ea47c38c24f56f7a9ceb168f324e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7571/magpie-cli-linux-arm64"
      sha256 "825298111b29f4a3aec9d0481ec6579e8eb25d8ca4bfb148ecd3268ee29d6e93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7571/magpie-cli-linux-amd64"
      sha256 "d058f83cc26b8b7bab391a9e8393ce4287c8489e40fa4a2885bf6eae1c92f2cc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
