class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6550/magpie-cli-darwin-arm64"
      sha256 "5323c2efeaadb89220bd2078579928fb6f7117932578533b32aa678730e1465e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6550/magpie-cli-darwin-amd64"
      sha256 "74b00815f2ba31774801ee83a6f2a916c060f34940533e6959b23925d5626d13"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6550/magpie-cli-linux-arm64"
      sha256 "a786a40335cf85ecdbd41a9bfda5d53360a8a76471eb44bf5b6cc827a0e35493"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6550/magpie-cli-linux-amd64"
      sha256 "4188e0ad1f3c844321f106b915e016ebcc281420b63da1ca086790a758410d29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
