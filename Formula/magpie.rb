class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6211/magpie-cli-darwin-arm64"
      sha256 "4b7112b8e9eb2f326c14770ce81c9875a5ad16203f150463270bfd517cecb0b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6211/magpie-cli-darwin-amd64"
      sha256 "d24840bc5d1c653d5e32893db1004e703c1dc2c5d276ade75f0af0160bbee48c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6211/magpie-cli-linux-arm64"
      sha256 "dd8706b2c72beb2b0df97a4e0cf294beb3164cbc24412af671b370df3e955085"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6211/magpie-cli-linux-amd64"
      sha256 "7c6f36ea5b5b4507c96df5b95aa1898ac95546389c45edcfdc3e74523d8f8d9f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
