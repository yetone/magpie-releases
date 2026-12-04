class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5596/magpie-cli-darwin-arm64"
      sha256 "162353d9b662020cf24be96a4ba4e297e4d95fb5f6fdce163aa38d679da790a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5596/magpie-cli-darwin-amd64"
      sha256 "d52fea4152c0511a3a23104997ff284ec0762b48c81d92bf7a8a7bf1183e481f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5596/magpie-cli-linux-arm64"
      sha256 "a5c87553e269fa83e541d76eadae3d328690131372571ff22db685caed085be3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5596/magpie-cli-linux-amd64"
      sha256 "db3d749bc0334e94bd3f6f2ff8069a785313c6f0264595f4f02e69fd8009a70f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
