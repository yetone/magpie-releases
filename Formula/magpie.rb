class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6723/magpie-cli-darwin-arm64"
      sha256 "07f9f30248942365d4a3852dd75e93463f37dea0e6034e66acf799350abfb3d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6723/magpie-cli-darwin-amd64"
      sha256 "89e9252e446fb5e24cef1e62b119e5c7c0b96d1292c3bba19e949e9602ac3a1a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6723/magpie-cli-linux-arm64"
      sha256 "e33e29e7b5b9257cd4bc82ef06fc74df4a24164d5cd6541f7d98968c79f9326f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6723/magpie-cli-linux-amd64"
      sha256 "d43ab5a93cfd97b4be245906ac1c5e9d1eb2a7765784c58f17fd412c0c18acc8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
