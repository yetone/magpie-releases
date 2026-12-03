class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5524/magpie-cli-darwin-arm64"
      sha256 "d52a29c6bed099dc7368c833cc8ce0e563adfe1f5ceadfbc0c38c381fd52e194"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5524/magpie-cli-darwin-amd64"
      sha256 "2d68f6cfa3b790b4d6bea286e7d89e115fb5bcbaed0a15bfae50fad8d35d1b37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5524/magpie-cli-linux-arm64"
      sha256 "19342e68a4216c2c922a694c9da03202fc04b2941dfe7d4fc56723988e87b94b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5524/magpie-cli-linux-amd64"
      sha256 "bab9144f9476adc0f4a2adcf8a51ea015d637678036748bee0056e2cfa69fe53"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
