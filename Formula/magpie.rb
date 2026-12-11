class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6187/magpie-cli-darwin-arm64"
      sha256 "d2e948f450d3ba977e8ab2262a2af389c8047d47ba1f4126ffb2f67f24ae7fee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6187/magpie-cli-darwin-amd64"
      sha256 "baa88ff5c6979097dbc5fcded6fef3a5fa1b71619da19e142e6c33afa98189a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6187/magpie-cli-linux-arm64"
      sha256 "cf32275dfddc6324b7e8b1c5ae7ee942cf7d6c030424844cf126fcb592b5201f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6187/magpie-cli-linux-amd64"
      sha256 "6b9b1e21e7681e7fad6854c8c5c46720bc5cecd839f5d9f6c98e303b15c2c650"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
