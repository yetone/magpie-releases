class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5293/magpie-cli-darwin-arm64"
      sha256 "2a957bc2ad34b0070ae1742f06f401f1416f6298fa1b9dd12ba095efb975b09a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5293/magpie-cli-darwin-amd64"
      sha256 "afb3a1a6a98fc94d23355eeac53fa9217a3fdb30cd55115919850c8d721e6820"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5293/magpie-cli-linux-arm64"
      sha256 "c1b2d02fef106c8ae0d95bad8dbca8ccb79bfa5e9b84f5480b0e69e685942a4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5293/magpie-cli-linux-amd64"
      sha256 "e270dfdbac5bdf51c3c9cf18246f9a3919dd4a7c88f3d96c2cb6a30ea3880326"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
