class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5823/magpie-cli-darwin-arm64"
      sha256 "50519041927bd93474813e42e2b0e35e564c13aa0940e527d27489f440b2c0f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5823/magpie-cli-darwin-amd64"
      sha256 "2124c8f7db102427c5cc93ad7809dd09413a076dc4f8bc588250d763075f70f6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5823/magpie-cli-linux-arm64"
      sha256 "188ff75a8e175606dd3024a0b410641023f3fc7d5eacaae6c0c20b2d3224b688"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5823/magpie-cli-linux-amd64"
      sha256 "cf177a5c2ffd6bcb5fd363a2eb5822dca4cb9ab258c14c656c74e544b97575d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
