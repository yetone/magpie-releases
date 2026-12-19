class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6843/magpie-cli-darwin-arm64"
      sha256 "2d8001bc48fa6161fcb2a33639663e13d68fe0b5979600a4a54f476aa379a04b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6843/magpie-cli-darwin-amd64"
      sha256 "ca36d4b948e4c96bd3904bafb16c62f776f18119c865b336efc2e5c49cee8e69"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6843/magpie-cli-linux-arm64"
      sha256 "b0a20f3bccef8483f11a727ed7d51860522c1ee1f94f4c19a904fe12e09b2222"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6843/magpie-cli-linux-amd64"
      sha256 "b346539e7bc853b2e21608c3ebb58b840254df2be4bdc100051cfa6a920d5c8c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
