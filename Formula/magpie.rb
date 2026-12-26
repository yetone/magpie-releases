class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7729/magpie-cli-darwin-arm64"
      sha256 "f4af5d711dc85f92533b927bea406891d8f9a63a15c33c104154265c69ce0b92"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7729/magpie-cli-darwin-amd64"
      sha256 "13e0a5628276945d77db09d8c83116ae8e9ebef93b1b3eb8ff853aea8e89c9d6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7729/magpie-cli-linux-arm64"
      sha256 "ef79ab0946cab3955a9403d544a9d96d537654388bf5f88492612d0d3709144f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7729/magpie-cli-linux-amd64"
      sha256 "efb9afefdff2c57ba33dbbf05d78e30dad8361aef819b743dca4f4c813bf48b1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
