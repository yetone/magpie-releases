class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5157/magpie-cli-darwin-arm64"
      sha256 "5a2c20bf5fb2466a8752b8b11e9f0fc90eaef88d4e217db8ebc59d05385ff8bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5157/magpie-cli-darwin-amd64"
      sha256 "e2896faf79e8f409740f4d35308490e948e059457b2eb2c564fe08598a4d2777"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5157/magpie-cli-linux-arm64"
      sha256 "6edf073532699175f95006bb70f5b8b75c1f6d4577d2cf89904305333a5a5896"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5157/magpie-cli-linux-amd64"
      sha256 "450729b4ecdadfd86d343abac3fcf30940449a2f735745d89771991f8270e92e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
