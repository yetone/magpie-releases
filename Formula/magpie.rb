class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5947/magpie-cli-darwin-arm64"
      sha256 "082fc6aad4b50827c596a824e6faf225189adf77fc351f0f6ed07cf832932443"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5947/magpie-cli-darwin-amd64"
      sha256 "093c6c246b2b0b14cc1622343e007e891fcbb1c01c2de52484988cfc99470857"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5947/magpie-cli-linux-arm64"
      sha256 "f8b9cbe065d47c0dcffed173a2159bb2cb993fb09284cc7d60424910db2e91e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5947/magpie-cli-linux-amd64"
      sha256 "b2371e5b6ad5fe147070096bf2efb76236d5f00b78a547d5d09495c933666660"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
