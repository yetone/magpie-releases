class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5748/magpie-cli-darwin-arm64"
      sha256 "0ee6605da36ab4700e7623ffb8c33f8d0b1b7a148b998e41e07e6a35e883e5cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5748/magpie-cli-darwin-amd64"
      sha256 "ab45d16147c4e51e81e5a251a95cf810e8561d1ad746066cb4661dd9d0f2e1fa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5748/magpie-cli-linux-arm64"
      sha256 "d32068446dea4a2acd2affde7de1e748d5fdca747bdd8f30b57bb94225154316"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5748/magpie-cli-linux-amd64"
      sha256 "e3e0f4989089ade103ffbf05ecb26e5eb6a9c01bedcf447ffb23a97c138325fd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
