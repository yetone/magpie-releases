class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7460/magpie-cli-darwin-arm64"
      sha256 "3d591a24c5faaf7ea1728c297416e55a662dd3a3d99bd15d94512961f1910ec1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7460/magpie-cli-darwin-amd64"
      sha256 "c25298e36edd45dff15c616218340bac298c9a0a55bf6689275e715556ce2d23"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7460/magpie-cli-linux-arm64"
      sha256 "6b9056b8ff84edba5de4f95734967d0d9b8a81c9d8aad0cc8cda644070639d05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7460/magpie-cli-linux-amd64"
      sha256 "a5a37c91abfbd7feb284a0c5c4032f9a906af0117bddb2ff76ef5fc32520aafc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
