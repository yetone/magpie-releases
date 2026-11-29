class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5112/magpie-cli-darwin-arm64"
      sha256 "2c123814606235c8d96d9a38a25ff84705591d3051aac0d54e355ce2141747ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5112/magpie-cli-darwin-amd64"
      sha256 "0df20b56eb6bb1860983d8d152ab654bffffdf6658f76b8ec8cd7689cb175c18"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5112/magpie-cli-linux-arm64"
      sha256 "5458648385b4dd8b893bfc1794c13b802287aec04b21ad6bf413cba18c3e1806"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5112/magpie-cli-linux-amd64"
      sha256 "9004ba22e645f4f085204f53aeca05c2f21d71abdf3d79140095f1ba364f25a9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
