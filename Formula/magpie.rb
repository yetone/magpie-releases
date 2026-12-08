class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5977/magpie-cli-darwin-arm64"
      sha256 "048fe56c56b0b06737bd822501356a621bfedb88c836ca1fd9554e70630ea32d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5977/magpie-cli-darwin-amd64"
      sha256 "afac2e173766484ab3219dfb9316ea536f8dedcd11f60421edb33203d2e4f71f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5977/magpie-cli-linux-arm64"
      sha256 "fd9e3df443f6c870c77effaaac2880a8a5151d7fe139f1c32fefff0012957995"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5977/magpie-cli-linux-amd64"
      sha256 "f670df546f912b2df027dcd78eba44b9a1b40768eed3ecc69e2e6049e03b2ddc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
