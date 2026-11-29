class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5083/magpie-cli-darwin-arm64"
      sha256 "e1015c6290b2c2ee6a64841a4376ee72da6f6c146b93d0a9c7b51fa58609106c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5083/magpie-cli-darwin-amd64"
      sha256 "8ef03fe40a325ee6a2b06e0cb7ce1416728031342e99349516fb507ad9133fca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5083/magpie-cli-linux-arm64"
      sha256 "d83e9e39494b80b43512bae9b469fec8ae8972aa3dfc435e82f53ba7018e371b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5083/magpie-cli-linux-amd64"
      sha256 "82e4afef572e915087d0c4cf6c68cec9b5d10a5ee6b796e3e1e0e708d1fcda12"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
