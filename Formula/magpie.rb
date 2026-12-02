class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5348/magpie-cli-darwin-arm64"
      sha256 "586e2d37da12354deaad1a6de77a2b8aa2096288459832f7f227f759f5d6b8dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5348/magpie-cli-darwin-amd64"
      sha256 "43b14f9a244c19abe9b4c69211983190ed83fb5a4b1c99b49159fa06c53bfa58"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5348/magpie-cli-linux-arm64"
      sha256 "c7b5263ce83f21d723d6537824f9e26d1a6b2625af125018fd29c761f04d1bab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5348/magpie-cli-linux-amd64"
      sha256 "63f335f6c1dffc3a45ab503f177ae8dce5e3527078d351007213129ac199f8a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
