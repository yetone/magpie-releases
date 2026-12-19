class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6750/magpie-cli-darwin-arm64"
      sha256 "37e6ce6dae6531abe9d2261a72ff6492b171523f273a6bc3523913291d2b8722"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6750/magpie-cli-darwin-amd64"
      sha256 "2f4a9f8c87568f4dc25f17f48808914d018cc8c88d9a1160ffabc03be8dcc0d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6750/magpie-cli-linux-arm64"
      sha256 "fe6272b3fd8074c311c925927b0412e65fb65dfd05eec4aa64cb34348f411bc7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6750/magpie-cli-linux-amd64"
      sha256 "d55100da55923d1b43e4008302d9ba30822ce9face9c335eb68ced45298342bb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
