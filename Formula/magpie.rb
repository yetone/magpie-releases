class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7117/magpie-cli-darwin-arm64"
      sha256 "84943851df161b00d98248cd7c2c8ecc7a2cff83e3e6248bb98b3fa163ca0ead"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7117/magpie-cli-darwin-amd64"
      sha256 "cbb4a9092d6d4fc5845bc55ce382595bfbd73257bb11350baeb9627d54bf9e3b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7117/magpie-cli-linux-arm64"
      sha256 "3257c0b972e13a2946f893f4b24ed4b478930a7cc8c8c13bf03c6e88cfbe6581"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7117/magpie-cli-linux-amd64"
      sha256 "9290d96b5e7cc163c1d4b50c9e19ed5ece5f0c7e3d78e5189830f14ef07904d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
