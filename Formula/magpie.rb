class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6145/magpie-cli-darwin-arm64"
      sha256 "6017ee0a16d5e4f3f78ceadd81f3a2d369d2c92fc423bceefd11142fd78fa24a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6145/magpie-cli-darwin-amd64"
      sha256 "e24300815f8f8f5e7defb6ac4db6801e98156e48afed98d2134ec201602a7d2f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6145/magpie-cli-linux-arm64"
      sha256 "45c8bae35e4e8286ff256376c9f92e6d3a3ed18ece2ada47f8cab528f6810e89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6145/magpie-cli-linux-amd64"
      sha256 "1a0520392c8e5b06dd3cf620ff2450c1faf96e7f9e0ab99add644ab9aaf602cd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
