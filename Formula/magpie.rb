class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8201/magpie-cli-darwin-arm64"
      sha256 "c8c6a530adb5ae54f8c72810c629c3fb626bb0250f5ab0489827c7d152ffb59b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8201/magpie-cli-darwin-amd64"
      sha256 "be1565dd2426bfef121f55498d79e2300bcafe8d4e7320e5e03737b506a85de0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8201/magpie-cli-linux-arm64"
      sha256 "5ec9a734339af15a8cafd3c0fb823b0df00e79bdfb4a8d8c7d6cdf37b282d26a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8201/magpie-cli-linux-amd64"
      sha256 "6e3fe58da298e6c5fe5fb2dbc27609b40714123661ad44257f1a1be9ddf2255a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
