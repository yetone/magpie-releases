class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5467/magpie-cli-darwin-arm64"
      sha256 "ca6ee789465e7567c527bd07b02757ed154ba75790ac9745b1633bafa22ccfd7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5467/magpie-cli-darwin-amd64"
      sha256 "aa1ad99d8441f0f11fa881cb87b4b5eb2acee1381b1a7b017fdf3727283386b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5467/magpie-cli-linux-arm64"
      sha256 "ef05bf42574bff5dce6e56e98d32869c9d6e440ef0c42a88851911054b34d092"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5467/magpie-cli-linux-amd64"
      sha256 "bfdbb8b676ed51940324fb861e43b09a921fc86e199035077cda2f80838b3aea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
