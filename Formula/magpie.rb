class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7229/magpie-cli-darwin-arm64"
      sha256 "7b71a8324e197c60ead1ba5242e96e6c04bed9e62a8bce9a6c4a1b20997328e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7229/magpie-cli-darwin-amd64"
      sha256 "0b6d5117f514a3f060dceb0641399c244c536f7acbea0e96c13b2b6b79c282a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7229/magpie-cli-linux-arm64"
      sha256 "bf9888eb7554372e763dc2bcd57465f1d648941f38bf1ecca1cf8f2be9650a6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7229/magpie-cli-linux-amd64"
      sha256 "1b5ab12d382a4dc589a5d172897f0ba094393f4e6538aa8b9b955c6f711879e7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
