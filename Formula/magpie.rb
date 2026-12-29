class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7959/magpie-cli-darwin-arm64"
      sha256 "e17bac6ecc71af2d2a3f2d115ca25934f10a90bcce5fc781d1d6663c197e531b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7959/magpie-cli-darwin-amd64"
      sha256 "a59fb94592a1ac74774d0b88e95b1238d8c0a21bc837708eb6bf0f1f8d07f13b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7959/magpie-cli-linux-arm64"
      sha256 "dce91def1650da6232163f46b6f4c9d76661da64d51abab23437e2567e391719"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7959/magpie-cli-linux-amd64"
      sha256 "71ec35cecfcb57c4c6010564342cf3e6e017b2b6d6fb6cc904e682948bfda71e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
