class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6721/magpie-cli-darwin-arm64"
      sha256 "a47b2b5270377a408f883c1c890895d5abb1015a1f99e4517fad66a03dcc0cd3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6721/magpie-cli-darwin-amd64"
      sha256 "566fdbedb1cc2cedc11b415bfe2fa741affef3774a0a5b2f00b02d889c0ea5b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6721/magpie-cli-linux-arm64"
      sha256 "91261644080611424ec2dec3d351c41d6e76d3de703f01baffb6a7296f9ee60a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6721/magpie-cli-linux-amd64"
      sha256 "78dbf5612efff5b2d3da71723e089d265d84f7e81bc91d11a36402a691cac280"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
