class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5581/magpie-cli-darwin-arm64"
      sha256 "5a82f3371a8e758bb684120aaf70305559de0edd648b5b3304930d37b4bc4b1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5581/magpie-cli-darwin-amd64"
      sha256 "8a8b7301a5e9ed6a3a2ad415dd036ae3f4f9ff8daf8de0489ba989d5d53635c4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5581/magpie-cli-linux-arm64"
      sha256 "9a4e7b491963a1e03a032148445ff51e628d2e667e3f5f0c2c0fbc0234141ea2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5581/magpie-cli-linux-amd64"
      sha256 "b969ac79762265f18b6441b3a7823146a15c137b540811eb01f11e3a5f035c76"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
