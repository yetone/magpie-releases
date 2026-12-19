class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6847/magpie-cli-darwin-arm64"
      sha256 "0c2e58447c6f798a5057bc777ea76fc36c9b998591307e9d1e98e5955a840b97"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6847/magpie-cli-darwin-amd64"
      sha256 "369afb993e212386a2caaf3056b403f2cf937790819c7256669139a5f37be42f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6847/magpie-cli-linux-arm64"
      sha256 "31c4035efc34b7777a9674b1af157e3a03607afff43e2c1a1c49619a80d8d70b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6847/magpie-cli-linux-amd64"
      sha256 "004fd2de171c9beda0bbb47e550911cbd3bdc40059fd074729f5ef352d5a8ff2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
