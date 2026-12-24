class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7365/magpie-cli-darwin-arm64"
      sha256 "6bd83acbed5aea5c804704d760e9224b490ff4cbd4f4723d1f3a7bb8ce57c461"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7365/magpie-cli-darwin-amd64"
      sha256 "ae662311ed5069f186ebee94d951056ba4cf375e986d04527cda1c1d6b94118d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7365/magpie-cli-linux-arm64"
      sha256 "2ba98b2e0cd684e7c94bfd227d85eaae4e71d5443b84c9fd9d9330249d049105"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7365/magpie-cli-linux-amd64"
      sha256 "50af5aebacb9f2b1541d3ea7b7624d3a9b2dc18c3faf64943775b5ce4b755ae6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
