class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8116/magpie-cli-darwin-arm64"
      sha256 "736778bed5b0071633ba4fb3dfc6944a10b9de20d18836ed498b6df95f412dad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8116/magpie-cli-darwin-amd64"
      sha256 "da8ffdf475c9fe71c0ff70ceb7f3fb61ec19987eae32a2e1e9b84e58648c8710"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8116/magpie-cli-linux-arm64"
      sha256 "d12585b7ffa73a79dc2f65b765a9ec06bba8d74c8778fc1c138d20551d97c8be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8116/magpie-cli-linux-amd64"
      sha256 "9e4797ddca0a0a87a543e0f062f2eccd28c1534d18c1d90b2a88fdd8a8181198"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
