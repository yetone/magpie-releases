class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7436/magpie-cli-darwin-arm64"
      sha256 "061f11fa2003b2625d36173aa33c4b1115a9478d676fb2899abeae5bb05b6d4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7436/magpie-cli-darwin-amd64"
      sha256 "c958119d067d8e6afe6d3e1e925948681f2be4ad7847a294c5ee254c9a7f8d8d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7436/magpie-cli-linux-arm64"
      sha256 "c29e6e65df82bc41ca03103ba700d1389fd7d350d3c3cb34de7ff079000e8758"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7436/magpie-cli-linux-amd64"
      sha256 "366f4deedf0600bd3c0ec12696aa9171133da4328ba834395838f090157afbe3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
