class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5281/magpie-cli-darwin-arm64"
      sha256 "0f08319f852541f283fe70feabbb27bbd0e17a64972b5ebb15813c006a5757b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5281/magpie-cli-darwin-amd64"
      sha256 "4d4450404299ae77498364fe0d9f36cb28643e1a40051d43ef53569fd2fbceda"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5281/magpie-cli-linux-arm64"
      sha256 "b08d9d5e640e7c1f6ac7e49b8609992a9c5224ca67da665b80f1fc908ef32ab7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5281/magpie-cli-linux-amd64"
      sha256 "7d3e323e803034f33a5a4d037f10e85afa813e2a574f927ea20ce8edad373a0e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
