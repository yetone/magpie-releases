class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6183/magpie-cli-darwin-arm64"
      sha256 "655f58a0d21bbcd476e133a2d7f8e6dd76989d0e22a2dbea99117a02bfd66697"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6183/magpie-cli-darwin-amd64"
      sha256 "4b0f85845444d0acc5fec4a9a5813a85b1d9f078baf40bc311d0c6a54ad52778"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6183/magpie-cli-linux-arm64"
      sha256 "14ee5b251a98c025b7d370eab1ac8a6a76b3718ed80145da3a65bd18cde2d6b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6183/magpie-cli-linux-amd64"
      sha256 "f1010456469c140008ab104f825a82a2b9cacc1cdcd959e1a9e70169baf2ce5b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
