class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7642/magpie-cli-darwin-arm64"
      sha256 "9d93af77b1e3d167c887e614d39e6288af2facf18e1509d50e68e51235d82008"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7642/magpie-cli-darwin-amd64"
      sha256 "d1a9f07561401b02d0435890a7f14e8a095f1ea4bf3ab397f0092455f6669a0f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7642/magpie-cli-linux-arm64"
      sha256 "af2d0f7c2fa1e051c6a9a3e59dc5dc93698a867b73ebee70a066c27e42efa364"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7642/magpie-cli-linux-amd64"
      sha256 "dedcf24814f2563bd895e3af2fb5e2d6fcf9b2c3301c0f4cc30ce12a3ab0ac9d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
