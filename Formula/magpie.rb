class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6287/magpie-cli-darwin-arm64"
      sha256 "e9af08a6a6791fb323808353c1a1d6836fe308b2fb6e30a65c4e03a9d9452a15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6287/magpie-cli-darwin-amd64"
      sha256 "139cce202253b41ed87935da6fa21e1deee64f6619dd81fa8ca60e75e691680c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6287/magpie-cli-linux-arm64"
      sha256 "b1c62c0d0c5d148abc27aa4ab6c96f41597a1358dfbac09a70b6287c891ba61a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6287/magpie-cli-linux-amd64"
      sha256 "326719a52ddc1549530749cb27600c53c1ba3469660dd99d9d5003a085413fca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
