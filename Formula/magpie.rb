class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8197/magpie-cli-darwin-arm64"
      sha256 "a190e96804407eca5c46695559873314d405eb874b66076ad473a730bf46eb99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8197/magpie-cli-darwin-amd64"
      sha256 "96f4c6065f61e4bf4046e0316f4f1f1c069415eb579716918f6f0d69f91f4b5d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8197/magpie-cli-linux-arm64"
      sha256 "3bf4cfcbe03565f89e70bebb6e3d99c9c07aa9f794daa3f2f090363b656adf83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8197/magpie-cli-linux-amd64"
      sha256 "27590d3a8b6786fa7312cdb71700c82bdd853747b8f6530d28be88d71936176a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
