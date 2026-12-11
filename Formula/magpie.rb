class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6257/magpie-cli-darwin-arm64"
      sha256 "9184ff3caa8255b751e462c16f46628f439f3eb690d9bdc45b291fb7dc320f94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6257/magpie-cli-darwin-amd64"
      sha256 "0441e410ae728a6db7c1937026a6be05b46a9a350362498e9a1db896c73255f3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6257/magpie-cli-linux-arm64"
      sha256 "b373178ba9befc3fc87a60f4c2bd77f219684e2d64e24ba0aba42d61bbe10d06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6257/magpie-cli-linux-amd64"
      sha256 "cbc4b1a5f92ce968aeb452dad2d8720cbcda16136caedb9b7d6d526100856998"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
