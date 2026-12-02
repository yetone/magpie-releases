class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5392/magpie-cli-darwin-arm64"
      sha256 "06db322c5638c64d6d3108a48266480186e65164bb40d51f6eae2fdfdd61a4a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5392/magpie-cli-darwin-amd64"
      sha256 "299aa293593df4d598530a136e879a2c403c0b9a46e175ffdc4303a502918a28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5392/magpie-cli-linux-arm64"
      sha256 "f5d965684c838340b0ec4c4ce7608d5e9cad6596d3b023e563ea12ca637b4310"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5392/magpie-cli-linux-amd64"
      sha256 "19684b7faf2ff5175d33ad45e0c7085c079f5435ec6d7778ae9d42f000118486"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
