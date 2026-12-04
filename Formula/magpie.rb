class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5646/magpie-cli-darwin-arm64"
      sha256 "521a120912ca649ad2281d1b14e1794422cd1caeb3dd8e5d66d342f59bfcdf79"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5646/magpie-cli-darwin-amd64"
      sha256 "535e29d63e34139b6caf65a34511a4aca3a39a9c73be17636b60aaa1363a0328"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5646/magpie-cli-linux-arm64"
      sha256 "ed2d5d60ff736c31ebe7a1ac50fe6842e01fd754ffa57c65e4b229bb34d81c9e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5646/magpie-cli-linux-amd64"
      sha256 "5abe772852e613f4f51bc97e53cbf220d88ee259f8915e90b710f401ae2b32a9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
