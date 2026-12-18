class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6660/magpie-cli-darwin-arm64"
      sha256 "de6483ffc03f34654b63c070a6d5f8813dc840f22665706056522a8e2b8c4adc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6660/magpie-cli-darwin-amd64"
      sha256 "8c7845d546d1f2370b0d71d3ab35172bb7d68505e599feb6100ca8d28969e88c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6660/magpie-cli-linux-arm64"
      sha256 "f73363c495526cdf3d4cf9dab0facc389fb44cf1625e97d5052dd2f4c278d5a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6660/magpie-cli-linux-amd64"
      sha256 "3381f57171edf75e114f1885991071583c5ea08b8f25d49b3144260e8c630b8f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
