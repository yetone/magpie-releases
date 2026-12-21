class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7017/magpie-cli-darwin-arm64"
      sha256 "5783451d9412fbb50eca65d4ce68dc4b32f99922f3bc67e9aacbdeb714918300"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7017/magpie-cli-darwin-amd64"
      sha256 "4ec8172a230761baaee45b5a668e26ac3e88c6584fdb095280595f333f14f3d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7017/magpie-cli-linux-arm64"
      sha256 "c8c0fb5b6db88c00d5358116d854b111d4f92001c191d02b87d82db4219c004e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7017/magpie-cli-linux-amd64"
      sha256 "64bad12794ebba940d92ec7fd147bf72b901f5b660bbf9c867b4536e9f462327"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
