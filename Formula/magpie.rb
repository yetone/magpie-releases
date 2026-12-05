class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5696/magpie-cli-darwin-arm64"
      sha256 "70a51eb7e426d36a915e84a723c2d7010f62a7526b47859d7785f01b2e6d300e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5696/magpie-cli-darwin-amd64"
      sha256 "4cb7fd32791af8421101175e77dccfa9fa6d105a24f3770f0a57ddf48195b94f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5696/magpie-cli-linux-arm64"
      sha256 "e0fa1b7042bd8429b30c314e676db45272e7ae8084a64e123f2ca8d913e31bf4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5696/magpie-cli-linux-amd64"
      sha256 "e4b0bed35f4c3ef6ba50074e45be7523e10217f22fffdb66547a93a1de326b6f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
