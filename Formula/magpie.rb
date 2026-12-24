class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7461/magpie-cli-darwin-arm64"
      sha256 "62217c0f66c798c35f8039cd7dff82ad857d3a847112ad17740cbd7eedf4f39f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7461/magpie-cli-darwin-amd64"
      sha256 "8a4688e26e3d1bd7b39ca09ae40192e94d573ea8fe7bc5ebfbc9bf1e6b6c4f5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7461/magpie-cli-linux-arm64"
      sha256 "2b1015bdeccafc0ffdd1783feebbf9abdbbddff9486d2b384fd27843650bca5a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7461/magpie-cli-linux-amd64"
      sha256 "c5ab5626e10275d828f71203953b294e5f635631c40ab936e430cc3b88ea29ea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
