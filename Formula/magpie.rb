class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7727/magpie-cli-darwin-arm64"
      sha256 "ca6733f5a4eed5c4c18dfcee47f4920f817f14df84b8487764fa9c4a79a65e36"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7727/magpie-cli-darwin-amd64"
      sha256 "3d03e781658b507eac9a118e67e01fcaa0438a9109b0920f8f2c6d53b3eab894"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7727/magpie-cli-linux-arm64"
      sha256 "24aaf784ea09f11f67fb9e84cc14d3f4fa4dd3caaaf6265701e99b3966ba41d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7727/magpie-cli-linux-amd64"
      sha256 "27346a8b693950b0530527ad419fc0f7dd741fa8320eab85e4061acc8ca8eabd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
