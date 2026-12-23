class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7190/magpie-cli-darwin-arm64"
      sha256 "e8a86ce5c16c08eb04e473b9b910f0d9c3928312ca1403c62e7e0edb4dece18a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7190/magpie-cli-darwin-amd64"
      sha256 "51b469569f404d76a7c8da21dbec682719d842a3baae46392bcd8e548dbf9b48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7190/magpie-cli-linux-arm64"
      sha256 "64ef39352a18c96505ca0ff17d443e9e8dfcd1e77000c08de8a8728e778d3ba3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7190/magpie-cli-linux-amd64"
      sha256 "505c9e5e0713a88e2ed0d8bf930516543baa4a8958c93f8696806233467fa7d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
