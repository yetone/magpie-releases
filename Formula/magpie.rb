class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7456/magpie-cli-darwin-arm64"
      sha256 "4e6d0148508fe5175d0c37526e41ae3b87309b7fa67def71bd433123090e6698"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7456/magpie-cli-darwin-amd64"
      sha256 "258eb23c8ac50a78a499122885e10279301349faa4fab320b81f555d8aa0ee6a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7456/magpie-cli-linux-arm64"
      sha256 "2d056d12f0f5b438f0086b92f9ec93311421fd98df667a30ee9f386af0cdfa33"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7456/magpie-cli-linux-amd64"
      sha256 "7a9a5cd7e42668c8e95afaa0ebe29a341b4b6a47d62aa3c46af38b15175faf6c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
