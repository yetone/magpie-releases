class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5077/magpie-cli-darwin-arm64"
      sha256 "23e95c2a9f57edc685e70d4381018c641dbb8c29828a567225bb7a275ffc81eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5077/magpie-cli-darwin-amd64"
      sha256 "825ab1005297232db91eab8ab55eeaf73df57a9c3e9bdc1aac48e7c4de6ec1b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5077/magpie-cli-linux-arm64"
      sha256 "3abd3db02b1ee063e42b8433b0fe7c0971292926b23bc0a2e3acfb087275ce70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5077/magpie-cli-linux-amd64"
      sha256 "8bcf2a9be2c2f75ef0c7c65c5e780dbcedbb353f60a3945094a7d0d4f39537d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
