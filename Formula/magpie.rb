class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8181/magpie-cli-darwin-arm64"
      sha256 "7b1284e9612633a78952a0e01df87311c8dc0ebf75e32e24407a9f719006461c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8181/magpie-cli-darwin-amd64"
      sha256 "f2eeb980ef67af8b394044af8954833e398568c879f52f010d169a44d44615fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8181/magpie-cli-linux-arm64"
      sha256 "c4484d5bfbfa1a381e62923ed1a2a474246fc25886599b3a65084d1ea53af69b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8181/magpie-cli-linux-amd64"
      sha256 "34f1570e21cc02881b419f5adb895817de5cd13a7fbd5c39424a5d9dcfaaa924"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
