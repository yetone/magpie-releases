class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6929/magpie-cli-darwin-arm64"
      sha256 "c4e44b34f61135032ba5147e213e955a8da8b41eef367115614955d2f8f4ed9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6929/magpie-cli-darwin-amd64"
      sha256 "c6bc8937741c8e08a3382fd278daa164a403d31e60fffc1721d467e51e37207a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6929/magpie-cli-linux-arm64"
      sha256 "0d5fdff79ca77d7e8bb1e655ac02dbcf2dde895f73b595510ea87028cdf2d1a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6929/magpie-cli-linux-amd64"
      sha256 "9190b8bf417e0d4bef37a035da5c854a32d7f538510094d40caa0c4cdf5f2a24"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
