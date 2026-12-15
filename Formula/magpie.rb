class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6537/magpie-cli-darwin-arm64"
      sha256 "251ef9bff4aeedad37c61238e7751d9441806b04e52a30f4e47397c29d745fae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6537/magpie-cli-darwin-amd64"
      sha256 "489f20e8fbdf796ce28fc2c096557af07b02f4460753b12499a30e88a60970ee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6537/magpie-cli-linux-arm64"
      sha256 "4fe6430c11b4a7f8a67594b35fb2901418762e6ef69ac3b891d7ab99fe5311e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6537/magpie-cli-linux-amd64"
      sha256 "a51392fb0bf3dd90bd9b7937c2f1c24e1d1b87eea1b79b72c3f501b087ddbf6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
