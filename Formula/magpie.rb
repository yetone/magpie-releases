class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7661/magpie-cli-darwin-arm64"
      sha256 "adf61304cead65f0acf384ad33bb16114520d0b043724b082a4df7a21568ccad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7661/magpie-cli-darwin-amd64"
      sha256 "4aa989dd4fb9451c22bd9bcb4031e854f0dbbe0f118b027d90898b5419c736ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7661/magpie-cli-linux-arm64"
      sha256 "a1b7d8b64d7dd96c76738f4814a3c8914b76454d8b975a9e3a6f2ed0492f06c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7661/magpie-cli-linux-amd64"
      sha256 "aa3828d3216caa4048575112de0f7254d96e46a69a39788ec88c3a0ecbf48de8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
