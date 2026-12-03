class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5482/magpie-cli-darwin-arm64"
      sha256 "c163ff0d0d443fa87d66556264c3a556a620dd0b2b31f5a5c5212c3f5eb61dce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5482/magpie-cli-darwin-amd64"
      sha256 "c3caee901f7b13e5996bd96acf5715f16553c5d888a56a6706c08b72dfdc8c02"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5482/magpie-cli-linux-arm64"
      sha256 "1a7171e5fb6eb7478e50eb8cfe26ff7fb49158f18bc5b9613128271d4fc80228"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5482/magpie-cli-linux-amd64"
      sha256 "e6fbc5464d51ca62f3696322339603a569c435485ab85a80b1bc60af8b3f0ca1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
