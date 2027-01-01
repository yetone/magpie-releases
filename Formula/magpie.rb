class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8218/magpie-cli-darwin-arm64"
      sha256 "06dfadaa6c2503171b2407742ae85af8043a412758c443ee1b9fb94222151301"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8218/magpie-cli-darwin-amd64"
      sha256 "315721649c947eae8e8b0f40192a696d07628967c729bf348587287aba5373e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8218/magpie-cli-linux-arm64"
      sha256 "38e12411fe91244f71df9d3ff397a1086a9c79df7f0aa7c41411d8b4d8d56b8e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8218/magpie-cli-linux-amd64"
      sha256 "f60b3302881b2ec5031b529285f712e63bcc659e7ec04cbd24bdbee20223841c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
