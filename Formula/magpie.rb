class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7723/magpie-cli-darwin-arm64"
      sha256 "ee6dc0fde8af0cc09203b8925659396aa770639a9f60c98a6aed73ecc21b7507"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7723/magpie-cli-darwin-amd64"
      sha256 "938ae6d9af58a0416bc2913e6566376d12b5e1ba589fc5abfff4ddb7077e5dd5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7723/magpie-cli-linux-arm64"
      sha256 "662fd6fc3c49313bcb7936329a946d86c787f762a31bba86237753648d30ff69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7723/magpie-cli-linux-amd64"
      sha256 "327501c3376e14b44fc9bd2c5576bcb6039031bfc8c90fc30f9b336dca85e6f8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
