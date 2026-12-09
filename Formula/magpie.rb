class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6012/magpie-cli-darwin-arm64"
      sha256 "c38099d95ac2264146c67034568777bbdfe6529766a3ed4531a67a334fe3ece2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6012/magpie-cli-darwin-amd64"
      sha256 "eb89d615c3a59af05b3a7f2a37e8c22d9d2f71185c2344aef09d20bcd418b032"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6012/magpie-cli-linux-arm64"
      sha256 "ce0d73e74de000d8c1b53aaf1d3031c9cbeaae5db2520d28974a1c6c5ea38518"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6012/magpie-cli-linux-amd64"
      sha256 "57c47069da9b3595233c58212e17e0a232cda716f1337094c25188cc47e34c66"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
