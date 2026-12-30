class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8087/magpie-cli-darwin-arm64"
      sha256 "0a8ea286bc8c03e9448765af3b06278d313264974af93547d6454211090977b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8087/magpie-cli-darwin-amd64"
      sha256 "c8578cc876efdf2228540ef30987338fc680298a2c69d115c8b4d3daee6c3f0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8087/magpie-cli-linux-arm64"
      sha256 "980e8c93d3b47060234afefef4c77c4c8b3372211e50ad11a561aad8fa3826f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8087/magpie-cli-linux-amd64"
      sha256 "a55f419534e0438c77060fe3c20fcaf0875fa0cbe1bd1d6e8f325b8b49efc516"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
