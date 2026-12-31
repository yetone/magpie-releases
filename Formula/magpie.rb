class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8157/magpie-cli-darwin-arm64"
      sha256 "fc7d88988d835a85dd94a918dae2659e111c18b3c448ea2e380bde3e3b6daad4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8157/magpie-cli-darwin-amd64"
      sha256 "5194217a5ea03413ce1267096dd885be02a46731963778826b7183864572e325"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8157/magpie-cli-linux-arm64"
      sha256 "5c2379f27cc7810a3f7ff54af0b6ac68ec5eaaf86a5d9c3c052f1439a2ae1ba2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8157/magpie-cli-linux-amd64"
      sha256 "3cb0b7b60ddd4e9b9857c951a664d54c210e83bca1741d1475cd876eb159bd55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
