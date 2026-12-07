class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5908/magpie-cli-darwin-arm64"
      sha256 "05626b66ccddc336fd32e06fce11ef6f2736aa38ec4e5b6feeddf3a1f79ba9f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5908/magpie-cli-darwin-amd64"
      sha256 "fdf5db1358f1dc77dc1149766f8f3c8330d47c59553280c47b05437de8ab46f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5908/magpie-cli-linux-arm64"
      sha256 "d9ce8923a04c36e159f9aeb5580eeb6dd5e740b8da949041ebc5e787a8964473"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5908/magpie-cli-linux-amd64"
      sha256 "6f21faeb3cd65be787566e7af6db359f7a61a3cb01d4ea0c734fdca457adb687"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
