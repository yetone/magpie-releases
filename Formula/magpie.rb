class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5655/magpie-cli-darwin-arm64"
      sha256 "dd636c1d049ba35afd03f6218bf4bda71b65cad6818f9b8cb29ba46018369941"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5655/magpie-cli-darwin-amd64"
      sha256 "02c745972276c1404380df0a222ed06576295be38ce0668694ef9073f2044385"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5655/magpie-cli-linux-arm64"
      sha256 "7b780abc7e176eadba9fe76bccf8e4ab821bd47364d25a6a268f505db949d6a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5655/magpie-cli-linux-amd64"
      sha256 "4cde9db1723cbb285e511de5d8e27bc3c175f30a4922d6598a6448c3b98747ef"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
