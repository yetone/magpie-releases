class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6645/magpie-cli-darwin-arm64"
      sha256 "78a5d3f30d8aa263a545504c517b1e6ecbde6545d3aa2ed850bd3bfb3841093e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6645/magpie-cli-darwin-amd64"
      sha256 "b781ebc6f60f508bdf0e4de7a37c37c5b67467e4deffd395d28a73226b18e712"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6645/magpie-cli-linux-arm64"
      sha256 "1994f6ba54f5c37bfe29155d2615ec067f20bbc9368e145c90d62b52edd97348"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6645/magpie-cli-linux-amd64"
      sha256 "c62bbbb2671b8dd38b03c2c7d79ebc873f99a646ec12e4ebe16fea630c19a63c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
