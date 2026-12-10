class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6128/magpie-cli-darwin-arm64"
      sha256 "50a786a30a8b1d9104592a166a226bf8d982b810687b4cd8e4a745559b370f11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6128/magpie-cli-darwin-amd64"
      sha256 "fa9ee5d6a2ba3c0b5575ec90d7e0a85f4fbeb0d2ad83b783eaac4a84a8fc01ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6128/magpie-cli-linux-arm64"
      sha256 "1a9bd657abedf6f18511cc083715342c25abeffbd3b23aac9e8bc744040fb6ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6128/magpie-cli-linux-amd64"
      sha256 "8b98464fda4375ec9aa90419e643ebf2511966aa35f02ed5db537434f0837e1f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
