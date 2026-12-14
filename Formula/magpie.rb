class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6428/magpie-cli-darwin-arm64"
      sha256 "2792e36e82fe7f8347aaa3b63cb4ad3503aa65054bc9d574bae3294e9f65ea85"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6428/magpie-cli-darwin-amd64"
      sha256 "540a55b54daa015fb86fcb881a657dc5fa87f3c3c66fa41e18d46d77c6fcacfb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6428/magpie-cli-linux-arm64"
      sha256 "105c027c01635e2f104269c6021bebc9fd387cb1e00010a6aabf07c7f541f96a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6428/magpie-cli-linux-amd64"
      sha256 "0305dc1bfaad728365d42ad6f271dfdbe0a574abea62bdef5b544d3a81fc921f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
