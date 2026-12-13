class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6416/magpie-cli-darwin-arm64"
      sha256 "6c3268f53d6db3bfbd6bf976048cd596c97f26a5dccadf4cb3047e5e62ed1927"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6416/magpie-cli-darwin-amd64"
      sha256 "e13fd2e34fcf3c34be9bbd792f43aa217d0fbfe14470a942ee9004b7be286147"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6416/magpie-cli-linux-arm64"
      sha256 "57a54ca38b028acd134544f69ee6000ba2dcdecb501ee27fa32961aefb922d36"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6416/magpie-cli-linux-amd64"
      sha256 "99c94a28e69cf1a92691b99b2333dd6e795a11b09e04f2e98f5e2bdb2fab043f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
