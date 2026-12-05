class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5759/magpie-cli-darwin-arm64"
      sha256 "d0d4f1ae278df021ed10cc0764de1056b9d3cc0106839fe5fa87663f0c258ac3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5759/magpie-cli-darwin-amd64"
      sha256 "bad34c1085ce580c384217b41ca62f9665b2365e533e72f4595ab87d26bbb18b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5759/magpie-cli-linux-arm64"
      sha256 "a211fb62ee4f9ebe36a7d6b7df27bcf805644c842cc61dc0f8424c91da17e6db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5759/magpie-cli-linux-amd64"
      sha256 "387226bc00aeddfddb8aa07af0c41c9401c72fd3e8480687a9784cfb19f92ac7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
